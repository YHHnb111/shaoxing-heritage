package com.zyufl.backend.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.zyufl.backend.common.Result;
import com.zyufl.backend.dto.LoginDTO;
import com.zyufl.backend.dto.LoginVO;
import com.zyufl.backend.dto.RegisterDTO;
import com.zyufl.backend.entity.Admin;
import com.zyufl.backend.entity.User;
import com.zyufl.backend.exception.BusinessException;
import com.zyufl.backend.mapper.AdminMapper;
import com.zyufl.backend.mapper.UserMapper;
import com.zyufl.backend.utils.JwtUtils;
import com.zyufl.backend.utils.Md5Utils;
import jakarta.validation.Valid;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/auth")
public class AuthController {

    private final AdminMapper adminMapper;
    private final UserMapper userMapper;
    private final JwtUtils jwtUtils;

    public AuthController(AdminMapper adminMapper, UserMapper userMapper, JwtUtils jwtUtils) {
        this.adminMapper = adminMapper;
        this.userMapper = userMapper;
        this.jwtUtils = jwtUtils;
    }

    @PostMapping("/login")
    public Result<LoginVO> login(@Valid @RequestBody LoginDTO dto) {
        String md5Password = Md5Utils.md5(dto.getPassword());

        Admin admin = adminMapper.selectOne(new LambdaQueryWrapper<Admin>()
                .eq(Admin::getUsername, dto.getUsername()));
        if (admin != null) {
            if (admin.getStatus() != 1) {
                throw new BusinessException("账号已被禁用");
            }
            if (!admin.getPassword().equals(md5Password)) {
                throw new BusinessException("账号或密码错误");
            }
            return Result.success(buildVO(admin.getId(), admin.getUsername(), "admin", admin.getAvatar(), null));
        }

        User user = userMapper.selectOne(new LambdaQueryWrapper<User>()
                .eq(User::getUsername, dto.getUsername()));
        if (user == null) {
            throw new BusinessException("账号或密码错误");
        }
        if (user.getStatus() != 1) {
            throw new BusinessException("账号已被禁用");
        }
        if (!user.getPassword().equals(md5Password)) {
            throw new BusinessException("账号或密码错误");
        }
        return Result.success(buildVO(user.getId(), user.getUsername(), "user", user.getAvatar(), user.getNickname()));
    }

    @PostMapping("/register")
    public Result<Void> register(@Valid @RequestBody RegisterDTO dto) {
        Long userCount = userMapper.selectCount(new LambdaQueryWrapper<User>()
                .eq(User::getUsername, dto.getUsername()));
        if (userCount > 0) {
            throw new BusinessException("该账号已被注册");
        }
        Long adminCount = adminMapper.selectCount(new LambdaQueryWrapper<Admin>()
                .eq(Admin::getUsername, dto.getUsername()));
        if (adminCount > 0) {
            throw new BusinessException("该账号已被占用");
        }
        User user = new User();
        user.setUsername(dto.getUsername());
        user.setPassword(Md5Utils.md5(dto.getPassword()));
        user.setNickname(dto.getNickname() == null || dto.getNickname().isBlank() ? dto.getUsername() : dto.getNickname());
        user.setPhone(dto.getPhone());
        user.setGender(0);
        user.setStatus(1);
        userMapper.insert(user);
        return Result.success();
    }

    private LoginVO buildVO(Long id, String username, String role, String avatar, String nickname) {
        LoginVO vo = new LoginVO();
        vo.setToken(jwtUtils.generateToken(id, role, username));
        vo.setId(id);
        vo.setUsername(username);
        vo.setRole(role);
        vo.setAvatar(avatar);
        vo.setNickname(nickname);
        return vo;
    }
}
