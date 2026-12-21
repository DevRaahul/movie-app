package com.movieapp.service;

import com.movieapp.dto.AuthDtos.AuthResponse;
import com.movieapp.dto.AuthDtos.LoginRequest;
import com.movieapp.dto.AuthDtos.RegisterRequest;
import com.movieapp.dto.AuthDtos.UserDto;
import com.movieapp.entity.Role;
import com.movieapp.entity.User;
import com.movieapp.exception.ConflictException;
import com.movieapp.exception.UnauthorizedException;
import com.movieapp.repository.UserRepository;
import com.movieapp.security.JwtService;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional(readOnly = true)
public class AuthService {

    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;
    private final JwtService jwtService;

    public AuthService(UserRepository userRepository, PasswordEncoder passwordEncoder, JwtService jwtService) {
        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
        this.jwtService = jwtService;
    }

    @Transactional
    public AuthResponse register(RegisterRequest request) {
        String email = normalize(request.email());
        if (userRepository.existsByEmailIgnoreCase(email)) {
            throw new ConflictException("An account with this email already exists");
        }
        User user = new User();
        user.setName(request.name().trim());
        user.setEmail(email);
        user.setPasswordHash(passwordEncoder.encode(request.password())); // store only the hash
        user.setRole(Role.USER);
        userRepository.save(user);
        return new AuthResponse(jwtService.createToken(user), UserDto.from(user));
    }

    public AuthResponse login(LoginRequest request) {
        User user = userRepository.findByEmailIgnoreCase(normalize(request.email()))
                .filter(u -> passwordEncoder.matches(request.password(), u.getPasswordHash()))
                // Same message for "no such email" and "wrong password", so attackers can't
                // find out which emails have accounts.
                .orElseThrow(() -> new UnauthorizedException("Invalid email or password"));
        return new AuthResponse(jwtService.createToken(user), UserDto.from(user));
    }

    public UserDto me(Long userId) {
        return userRepository.findById(userId)
                .map(UserDto::from)
                .orElseThrow(() -> new UnauthorizedException("Your account no longer exists"));
    }

    private static String normalize(String email) {
        return email.trim().toLowerCase();
    }
}
