package com.homeservices.audio.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.homeservices.db.enums.ScriptType;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;
import java.util.UUID;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class AudioClip {

    @JsonProperty("clip_id")
    private UUID id;

    @JsonProperty("job_id")
    private String jobId;

    @JsonProperty("request_id")
    private String requestId;

    @JsonProperty("appointment_id")
    private Long appointmentId;

    @JsonProperty("content_id")
    private String contentId;

    @JsonProperty("no_of_speakers")
    private Long noOfSpeakers;

    @JsonProperty("speaker_names")
    private List<String> speakerNames;

    @Enumerated(EnumType.STRING)
    @JsonProperty("script_type")
    private ScriptType scriptType;

    @JsonProperty("download_url")
    private String downloadUrl;

    @JsonProperty("is_uploaded")
    private Boolean isUploaded;

    @JsonProperty("created_on")
    private String createdOn;

    @JsonProperty("updated_on")
    private String updatedOn;
}
