package com.campus.entity.vo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class AccountVO {
    private Long id;
    private String account;
    private String name;
    private String avatar;
    private String score;
    private List<String> labels;
}
