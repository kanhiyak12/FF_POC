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
public class TranscriptWithCoachableResp {
    @JsonProperty("transcript")
    List<Conversation> conversationList;

    @JsonProperty("coachable_moments")
    List<CoachableMomentResp> coachableMomentResponse;
}