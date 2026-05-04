package com.homeservices.audio.scheduler;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ObjectNode;
import com.homeservices.audio.utils.AudioUtil;
import com.homeservices.db.entity.AiTrainingEntity;
import com.homeservices.db.entity.MailEntity;
import com.homeservices.db.entity.UserEntity;
import com.homeservices.db.enums.AiTrainingStatusEnum;
import com.homeservices.db.enums.EmailType;
import com.homeservices.db.repository.AiTrainingRepository;
import com.homeservices.db.repository.MailRepository;
import com.homeservices.db.repository.UserRepository;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.messaging.simp.SimpMessagingTemplate;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

import java.time.Instant;
import java.util.List;

@Component
@Slf4j
public class TrainTheTrainerNotificationScheduler {

    private final AiTrainingRepository aiTrainingRepository;
    private final UserRepository userRepository;
    private final MailRepository mailRepository;
    private final AudioUtil audioUtil;
    private final SimpMessagingTemplate messagingTemplate;
    private final ObjectMapper mapper = new ObjectMapper();

    @Value("${ttt.completed.template-id}")
    String tttCompletedTemplateId;

    public TrainTheTrainerNotificationScheduler(AiTrainingRepository aiTrainingRepository, UserRepository userRepository, MailRepository mailRepository, AudioUtil audioUtil, SimpMessagingTemplate messagingTemplate) {
        this.aiTrainingRepository = aiTrainingRepository;
        this.userRepository = userRepository;
        this.mailRepository = mailRepository;
        this.audioUtil = audioUtil;
        this.messagingTemplate = messagingTemplate;
    }


    @Scheduled(fixedDelay = 60 * 1000)
    public void scheduledNotification() {
        log.info("Checking if Train the trainer is completed & notification not sent {}", Instant.now());
        //Get list of all AI trainings which are completed and notification not sent
        List<AiTrainingEntity> aiTrainingEntities = aiTrainingRepository.findByStatusAndIsNotificationSent(AiTrainingStatusEnum.COMPLETED, Boolean.FALSE);
        aiTrainingEntities.forEach(aiTrainingEntity -> {
            UserEntity userEntity = userRepository.findById(aiTrainingEntity.getUserId()).orElse(null);
            if (userEntity != null) {
                try {
                    log.info("Sending mail once training {} is complete to the user {}", aiTrainingEntity.getTrainingTitle(), userEntity.getEmail());
                    //Send the mail to the training creator
                    ObjectNode mailObj = mapper.createObjectNode();
                    mailObj.put("title", aiTrainingEntity.getTrainingTitle());
                    mailObj.put("lib_category", aiTrainingEntity.getTrainingCategory());
                    MailEntity mailEntity = audioUtil.buildMail(userEntity.getEmail(), null, userEntity.getId(), "Training Created!!", "Template Used - No need for Body", tttCompletedTemplateId, EmailType.INTERNAL_COMMUNICATION, mapper.writeValueAsString(mailObj));
                    mailRepository.save(mailEntity);
                    String message = aiTrainingEntity.getTrainingTitle() + " is now available. You can assign this training to your team from the Library.";
                    ObjectNode socketObj = mapper.createObjectNode();
                    socketObj.put("message", message);
                    socketObj.put("lib_category", aiTrainingEntity.getTrainingCategory());
                    log.info("Sending notification for training {} via socket to stream /socket/topic/ttt/{}", aiTrainingEntity.getTrainingTitle(), userEntity.getId());
                    //Send the notification via socket for in-app notification
                    messagingTemplate.convertAndSend("/socket/topic/ttt/" + userEntity.getId(), mapper.writeValueAsString(socketObj));
                } catch (JsonProcessingException e) {
                    throw new RuntimeException(e);
                }
            }
            aiTrainingEntity.setIsNotificationSent(Boolean.TRUE);
        });

        aiTrainingRepository.saveAll(aiTrainingEntities);

    }
}
