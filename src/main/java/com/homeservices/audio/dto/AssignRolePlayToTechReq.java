package com.homeservices.audio.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AssignRolePlayToTechReq {
    @JsonProperty("tech_ids")
    List<Long> techIds;

    @JsonProperty("markets")
    List<String> markets;

    @JsonProperty("role_play_id")
    Long rolePlayId;

    @JsonProperty("message")
    String message;

}
