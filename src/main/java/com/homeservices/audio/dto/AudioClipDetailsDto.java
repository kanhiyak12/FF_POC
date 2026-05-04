package com.homeservices.audio.dto;

import com.homeservices.db.enums.ScriptType;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class AudioClipDetailsDto {
    private String jobId;
    private Long appointmentNo;
    private List<ScriptType> scriptTypes;
}
