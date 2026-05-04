package com.homeservices.audio.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.homeservices.db.entity.CoachableMomentsEntity;
import jakarta.persistence.Column;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CoachableMomentResp {

    @JsonProperty("id")
    Long id;

    @JsonProperty("job_id")
    Long jobId;

    @JsonProperty("appointment_id")
    Long appointmentId;

    @JsonProperty("time")
    Integer time;

    @JsonProperty("whats_happening")
    String whatsHappening;

    @JsonProperty("key_area_of_focus")
    String keyAreaOfFocus;

    @JsonProperty("tracker_point")
    String trackerPoint;

    @JsonProperty("context")
    String context;
}