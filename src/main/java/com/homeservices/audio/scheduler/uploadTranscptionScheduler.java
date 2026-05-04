package com.homeservices.audio.scheduler;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.homeservices.audio.dto.TranscriptWithCoachableResp;
import com.homeservices.audio.service.TorchManagerService;
import com.homeservices.db.entity.TorchJobEntity;
import com.homeservices.db.repository.AudioClipRepository;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.scheduling.annotation.EnableScheduling;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

import java.io.File;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
@Component
@Slf4j
@EnableScheduling
public class uploadTranscptionScheduler {
    private AudioClipRepository audioClipRepository;
    private TorchManagerService torchManagerService;
    public uploadTranscptionScheduler(AudioClipRepository audioClipRepository, TorchManagerService torchManagerService) {
        this.audioClipRepository = audioClipRepository;
        this.torchManagerService = torchManagerService;
    }
    //@Scheduled(cron = "*/5 * * * * *")

    @Scheduled(cron = "0 30 11 * * *", zone = "Asia/Kolkata")
  // @Scheduled(cron = "0 0 */2 * * *")
    public ResponseEntity<TranscriptWithCoachableResp> getTranscriptionFilePoc() {
        boolean includeCoachableMoments = false;
        TranscriptWithCoachableResp response = null;
        try {
            List<TorchJobEntity> entities = torchManagerService.getTranscriptionFalse();
            log.info("Found {} jobs with transcription upload set to false.", entities.size());
            Path tempFile=null;
            for (TorchJobEntity entity : entities) {
                String jobId = String.valueOf(entity.getJobId());
                Long callId = entity.getLeadCall().getLeadCallId();
                String requestId = entity.getRequestId();
                log.debug("Processing jobId={}, callId={}, requestId={}", jobId, callId, requestId);
                try {
                    // Fallback method if file is not found
                    response = torchManagerService.getTranscriptionFileForTorch(jobId, includeCoachableMoments);
                } catch (Exception fallbackException) {
                    log.error("Fallback also failed for jobId={}: {}", jobId, fallbackException.getMessage(), fallbackException);
             continue;
                }

                if (response != null && response.getConversationList() != null) {
                    try {
                        ObjectMapper mapper = new ObjectMapper();
                        String json = mapper.writeValueAsString(response.getConversationList());
                        tempFile= Files.createTempFile("conversation", ".json");
                        Files.write(tempFile, json.getBytes(StandardCharsets.UTF_8));
                        File jsonFile = tempFile.toFile();

                        String extension = ".json";
                        String fileKey = generateFileKey(callId, extension, requestId);
                        log.debug("Generated fileKey: {}", fileKey);

                        String uploadResponse = torchManagerService.upoloadJsonFile(jsonFile, fileKey);

                        if (uploadResponse != null) {
                            JsonNode rootNode = mapper.readTree(uploadResponse);
                            String contentKey = rootNode.path("contentKey").asText();

                            torchManagerService.updateTorchJobwithTrancptionPath(Long.parseLong(jobId), contentKey);
                            log.info("Updated transcription path for jobId={} with contentKey={}", jobId, contentKey);
                        }
                    } catch (Exception e) {
                        log.error("Error processing transcription for jobId={}, callId={}: {}", jobId, callId, e.getMessage(), e);
                    }
                    finally {
                        if (tempFile != null && Files.exists(tempFile)) {
                            try {
                                Files.delete(tempFile);
                                log.info("Temp file deleted: {}", tempFile.toAbsolutePath());
                            } catch (IOException e) {
                                log.warn("Failed to delete temp file: {}", tempFile.toAbsolutePath(), e);
                            }
                        }

                    }
                }
            }

            if (response == null) {
                log.info("No transcription response generated.");
                return new ResponseEntity<>(HttpStatus.NO_CONTENT);
            }

            log.info("Transcription processing completed successfully.");
            return new ResponseEntity<>(response, HttpStatus.OK);

        } catch (Exception e) {
            log.error("Unexpected error in getTranscriptionFilePoc: {}", e.getMessage(), e);
            return new ResponseEntity<>(HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    private String generateFileKey(Long callId, String extension, String requestId) {
        if (callId == null || extension == null || requestId == null) {
            throw new IllegalArgumentException("callId, extension, and requestId must not be null");
        }
        return callId + "/" + callId + "_" + callId + "_" + requestId + "_speaker" + extension;
    }
}
