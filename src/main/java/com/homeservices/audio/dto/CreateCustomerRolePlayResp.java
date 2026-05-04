package com.homeservices.audio.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.persistence.Column;
import lombok.*;

import java.time.OffsetDateTime;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CreateCustomerRolePlayResp {

    @JsonProperty("id")
    private Long id;

    @JsonProperty(value = "role_play_title")
    private String rolePlayTitle;

    @JsonProperty(value = "performance_criteria")
    private String performanceCriteria;

    @JsonProperty(value = "role_play_type")
    private String rolePlayType;

    @JsonProperty(value = "customer_profile")
    private String customerProfile;

    @JsonProperty(value = "purpose")
    private String purpose;

    @JsonProperty(value = "status")
    private String status;

    @JsonProperty(value = "avatar_id")
    private Long avatarId;

    @JsonProperty(value = "created_on")
    private OffsetDateTime createdOn;

    @JsonProperty(value = "updated_on")
    private OffsetDateTime updatedOn;
}
