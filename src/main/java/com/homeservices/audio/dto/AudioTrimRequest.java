package com.homeservices.audio.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class AudioTrimRequest {
    private String jobId;
    private Long appointmentNo;
    private List<SegmentDto> segments;
}
