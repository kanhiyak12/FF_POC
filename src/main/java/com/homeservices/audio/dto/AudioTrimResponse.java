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
public class AudioTrimResponse {
    private ScriptType scriptType;
    private String downloadUrl;
    private String fileKey;
}
