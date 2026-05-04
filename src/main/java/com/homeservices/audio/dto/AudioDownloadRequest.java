package com.homeservices.audio.dto;

import com.homeservices.db.enums.ScriptType;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class AudioDownloadRequest {
    private String jobId;
    private Long appointmentNo;
    private ScriptType scriptType;
}
