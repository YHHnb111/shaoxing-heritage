package com.zyufl.backend.dto;

import lombok.Data;

@Data
public class LoginVO {

    private String token;

    private Long id;

    private String username;

    private String role;

    private String avatar;

    private String nickname;
}
