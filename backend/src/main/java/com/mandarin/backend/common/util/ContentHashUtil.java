package com.mandarin.backend.common.util;

import lombok.extern.slf4j.Slf4j;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

@Slf4j
public class ContentHashUtil {
    public String hash(String text) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256"); // SHA-256으로 암호화
            md.update(text.getBytes());

            return byteToString(md.digest());
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    public String byteToString(byte[] bytes) {
        StringBuilder sb = new StringBuilder();
        for (byte b : bytes) {
            sb.append(String.format("%02x", b));
        }

        return sb.toString();
    }
}