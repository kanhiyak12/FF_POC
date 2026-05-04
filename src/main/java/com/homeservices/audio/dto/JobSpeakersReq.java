package com.homeservices.audio.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class JobSpeakersReq {
    @JsonProperty("job_id")
    Long jobId;

    @JsonProperty("audio_timing")
    Long audioTimings;

    @JsonProperty("audio_extension")
    String extension;

    @JsonProperty("appointment_id")
    private Long appointmentId;

    @JsonProperty("request_id")
    private String requestId;

    @JsonProperty("speaker1")
    String speaker1;

    @JsonProperty("speaker2")
    String speaker2;

    @JsonProperty("speaker3")
    String speaker3;

    @JsonProperty("is_practice_job")
    Boolean isPracticeJob;

    @JsonProperty("customerConsentDeclined")
    boolean customerConsent;
}
