package com.movieapp.security;

import com.movieapp.entity.User;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.security.oauth2.jose.jws.MacAlgorithm;
import org.springframework.security.oauth2.jwt.JwsHeader;
import org.springframework.security.oauth2.jwt.JwtClaimsSet;
import org.springframework.security.oauth2.jwt.JwtEncoder;
import org.springframework.security.oauth2.jwt.JwtEncoderParameters;
import org.springframework.stereotype.Service;

import java.time.Duration;
import java.time.Instant;
import java.util.List;

/** Issues a login token for a user. */
@Service
public class JwtService {

    private final JwtEncoder encoder;
    private final Duration validity;

    public JwtService(JwtEncoder encoder, @Value("${app.jwt.expiration-hours}") long hours) {
        this.encoder = encoder;
        this.validity = Duration.ofHours(hours);
    }

    public String createToken(User user) {
        Instant now = Instant.now();
        JwtClaimsSet claims = JwtClaimsSet.builder()
                .issuer("movie-app")
                .subject(user.getId().toString())          // who: the user id
                .claim("name", user.getName())
                .claim("email", user.getEmail())
                .claim("roles", List.of(user.getRole().name())) // what they may do
                .issuedAt(now)
                .expiresAt(now.plus(validity))             // token stops working after this
                .build();
        JwsHeader header = JwsHeader.with(MacAlgorithm.HS256).build();
        return encoder.encode(JwtEncoderParameters.from(header, claims)).getTokenValue();
    }
}
