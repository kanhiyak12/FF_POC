package com.homeservices.audio.scheduler;

import com.homeservices.audio.utils.TranscriptionFileUtility;
import com.homeservices.db.entity.*;
import com.homeservices.db.enums.CategoryClipSource;
import com.homeservices.db.enums.CategoryClipType;
import com.homeservices.db.repository.*;
import com.homeservices.feignapi.client.ai.AISummaryClient;
import com.homeservices.feignapi.client.cloudstorage.CloudStorageServiceClient;
import com.homeservices.feignapi.dto.req.ai.AIOutlineSummaryReq;
import com.homeservices.feignapi.dto.response.ai.AISummaryResponse;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Pageable;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

import java.io.IOException;
import java.time.Instant;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Component
@Slf4j
public class PerfAnalysisForCustomerRolePlayScheduler {

    CustomerRolePlayUserMapRepository customerRolePlayUserMapRepository;
    CustomerRolePlayPerfRepository customerRolePlayPerfRepository;
    RagScriptMasterRepository ragScriptMasterRepository;
    CloudStorageServiceClient cloudStorageServiceClient;
    UserRepository userRepository;
    AISummaryClient aiSummaryClient;
    LibraryRepository libraryRepository;

    public PerfAnalysisForCustomerRolePlayScheduler(CustomerRolePlayUserMapRepository customerRolePlayUserMapRepository, CustomerRolePlayPerfRepository customerRolePlayPerfRepository, LibraryRepository libraryRepository,
                                                    RagScriptMasterRepository ragScriptMasterRepository, CloudStorageServiceClient cloudStorageServiceClient, UserRepository userRepository, AISummaryClient aiSummaryClient) {
        this.customerRolePlayUserMapRepository = customerRolePlayUserMapRepository;
        this.customerRolePlayPerfRepository = customerRolePlayPerfRepository;
        this.ragScriptMasterRepository = ragScriptMasterRepository;
        this.cloudStorageServiceClient = cloudStorageServiceClient;
        this.userRepository = userRepository;
        this.aiSummaryClient = aiSummaryClient;
        this.libraryRepository = libraryRepository;
    }

    @Scheduled(fixedDelay = 60 * 1000)
    public void perfAnalysisForCustomerRolePlay() {
        log.info("Scheduler for perf analysis for customer role play :: {}", Instant.now());
        List<CustomerRolePlayUserMapEntity> customerRolePlayUserMapEntities =
                customerRolePlayUserMapRepository.findByIsUploadedAndIsPerfAnalysisCompleted(Boolean.TRUE, Boolean.FALSE);
        log.info("customer role play with perf analysis pending -> size !! {}", customerRolePlayUserMapEntities.size());
        List<CustomerRolePlayUserMapEntity> updatedCustomerRolePlayUserMapEntities = new ArrayList<>();
        customerRolePlayUserMapEntities.forEach(customerRolePlayUserMapEntity -> {
           // List<String> perScriptCategories = Arrays.asList(customerRolePlayUserMapEntity.getCustomerRolePlayEntity().getPerformanceCriteria().split(","));
            List<String> perScriptCategories = Arrays.stream(
                            customerRolePlayUserMapEntity.getCustomerRolePlayEntity().getPerformanceCriteria().split(","))
                    .map(String::trim)
                    .map(String::toUpperCase)
                    .collect(Collectors.toList());
            List<RagScriptMasterEntity> ragScriptMasterEntities = ragScriptMasterRepository.findByScriptTypeIn(perScriptCategories);
            if (doPerfAnalysis(ragScriptMasterEntities, customerRolePlayUserMapEntity)) {
                customerRolePlayUserMapEntity.setIsPerfAnalysisCompleted(true);
                updatedCustomerRolePlayUserMapEntities.add(customerRolePlayUserMapEntity);
            }
        });
        log.info("customer role play updated with perf analysis -> size !! {}", updatedCustomerRolePlayUserMapEntities.size());
        if (!customerRolePlayUserMapEntities.isEmpty())
            customerRolePlayUserMapRepository.saveAll(updatedCustomerRolePlayUserMapEntities);
    }


    public boolean doPerfAnalysis(List<RagScriptMasterEntity> ragScriptMasterEntities, CustomerRolePlayUserMapEntity customerRolePlayUserMapEntity) {
        try {
            String downloadUrl = cloudStorageServiceClient
                    .generateDownloadUrl(customerRolePlayUserMapEntity.getTranscriptionFileKey())
                    .getDownloadUrl();
            Optional<UserEntity> userEntityOptional = userRepository.findByStTechEmpId(customerRolePlayUserMapEntity.getUserId());
            String techName = userEntityOptional.get().getFirstName() + (userEntityOptional.get().getLastName() != null ? " " + userEntityOptional.get().getLastName() : "");
            String jsonConversation = TranscriptionFileUtility.downloadAndReadTranscriptionFile(downloadUrl);
            String conversationWithSpeakerMapped = TranscriptionFileUtility.jsonConversationToString(jsonConversation, AudioClipEntity.builder().speaker1(techName + "=Technician").speaker2("Ai=Customer").build());

            List<CustomerRolePlayPerfEntity> customerRolePlayPerfEntityExistingList = customerRolePlayPerfRepository.findByRolePlayUserId(customerRolePlayUserMapEntity.getId());
            if (!customerRolePlayPerfEntityExistingList.isEmpty()) {
                log.info("Deleting older perf data!! {}", customerRolePlayPerfEntityExistingList.size());
                customerRolePlayPerfRepository.deleteAll(customerRolePlayPerfEntityExistingList);
                log.info("Deleted older perf data!!");
            }

            List<CustomerRolePlayPerfEntity> customerRolePlayPerfEntities = new ArrayList<>();
            List<LibraryEntity> libraryEntities = new ArrayList<>();
            ragScriptMasterEntities.forEach(data -> {
                Optional<AISummaryResponse> aiSummaryResponse;
                try {
                    log.info("Querying summary for the script :: {} ", data.getScriptType());
                    aiSummaryResponse = aiSummaryClient.getScriptsAndOutlinesSummary(AIOutlineSummaryReq.builder()
                            .transcript(conversationWithSpeakerMapped)
                            .type(data.getScriptType())
                            .build());
                    log.info("Got the summary!!");
                    customerRolePlayPerfEntities.add(CustomerRolePlayPerfEntity.builder()
                            .rolePlayUserId(customerRolePlayUserMapEntity.getId())
                            .techId(customerRolePlayUserMapEntity.getUserId())
                            .perfCategory(data.getScriptType())
                            .summary(aiSummaryResponse.get().getSummary())
                            .build());

/*                    log.info("Adding audio to the library!!");
                    Optional<LibraryEntity> libraryEntity = libraryRepository.findByCategoryTitle(data.getScriptType().replace("_", " ").toLowerCase(), Pageable.unpaged()).stream().findFirst();
                    //Add audio in library as well
                    libraryEntities.add(LibraryEntity.builder()
                            .categoryTitle(libraryEntity.get().getCategoryTitle())
                            .categoryClipSource(CategoryClipSource.ROLE_PLAY)
                            .categoryClipType(CategoryClipType.AUDIO_RECORDING)
                            .categoryClipOwner(techName)
                            .fileKey(customerRolePlayUserMapEntity.getAudioFileKey())
                            .isUploaded(customerRolePlayUserMapEntity.getIsUploaded())
                            .categoryClipHeading(customerRolePlayUserMapEntity.getCustomerRolePlayEntity().getRolePlayTitle())
                            .categoryClipSubHeading(customerRolePlayUserMapEntity.getCustomerRolePlayEntity().getPurpose())
                            .categoryClipDescription(customerRolePlayUserMapEntity.getCustomerRolePlayEntity().getPurpose())
                            .categoryClipRecordedOn(customerRolePlayUserMapEntity.getRecordedOn())
                            .duration(customerRolePlayUserMapEntity.getDuration())
                            .build());
                    log.info("Added audio to the library: {}", libraryEntity);*/

                } catch (Exception e) {
                    log.error("Error while fetching rag chunks summary from Mistral :: {}", e.getMessage());
                }
            });
            customerRolePlayPerfRepository.saveAll(customerRolePlayPerfEntities);
            // libraryRepository.saveAll(libraryEntities);
            // log.info("Saved all the perf data & clips in library for role play mapping id :: {}", customerRolePlayUserMapEntity.getId());
            log.info("Saved all the perf data for role play mapping id :: {}", customerRolePlayUserMapEntity.getId());
            return true;
        } catch (IOException e) {
            log.error("Error occurred while fetching perf metrics for customer role play :: {}", e.getMessage());
            return false;
        }
    }
}
