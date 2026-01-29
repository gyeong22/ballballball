package com.mandarin.backend.dutchpay.entity;

public enum DutchpayStatus {
    PROCEEDING, // 진행중
    PAID,       // 전원 결제 완료(종료)
    CANCELED,   // 취소(더치페이 만든 사람이, 종료)
    EXPIRED     // 만료(조회 시점에 처리하기)
}
