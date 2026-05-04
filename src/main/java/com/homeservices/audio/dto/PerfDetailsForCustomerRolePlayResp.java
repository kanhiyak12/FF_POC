package com.homeservices.audio.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PerfDetailsForCustomerRolePlayResp {

    @JsonProperty("perf_category")
    String perfCategory;

    @JsonProperty("summary")
    String summary;
}
