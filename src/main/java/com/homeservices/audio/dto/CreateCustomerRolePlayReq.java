package com.homeservices.audio.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CreateCustomerRolePlayReq {

    String rolePlayTitle;
    String performanceCriteria;
    String rolePlayType;
    String customerProfile;
    String purpose;
    String status;
    Long avatarId;
}
