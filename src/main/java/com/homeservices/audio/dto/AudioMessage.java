package com.homeservices.audio.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AudioMessage {
    private Long rolePlayUserMappingId;
    private String sessionId;
    private int queryNum;
    private String audioData; // Assuming base64 encoded audio
    private String status;
}
