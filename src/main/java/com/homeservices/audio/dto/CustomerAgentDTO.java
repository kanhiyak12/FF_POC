package com.homeservices.audio.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CustomerAgentDTO {
    private Long leadCallId;
    private Long customerId;
    private String customerName;
    private Long agentId;
    private String agentName;
    private Long technicianId;
    private String technicianName;
    private  String createdOn;
    private String downloadUrl;



}

