package com.expenseapp.entity;

import lombok.*;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.SoftDelete;
import org.hibernate.annotations.UpdateTimestamp;
import jakarta.persistence.*;
import java.time.LocalDateTime;

/**
 * UserPreferences Entity - User settings and preferences
 */
@Entity
@Table(name = "user_preferences", indexes = {
    @Index(name = "idx_user_id", columnList = "user_id")
})
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@SoftDelete(columnName = "deleted_at")
public class UserPreferences {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @OneToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id", nullable = false, unique = true)
    private User user;

    @Column(length = 3)
    private String currency = "USD";

    @Column(length = 10)
    private String language = "en";

    @Column(length = 20)
    private String dateFormat = "yyyy-MM-dd";

    @Column(length = 50)
    private String timezone = "UTC";

    @Column(nullable = false)
    private Boolean notificationEmailEnabled = true;

    @Column(nullable = false)
    private Boolean notificationPushEnabled = true;

    @Column(nullable = false)
    private Boolean notificationSmsEnabled = false;

    @Column(length = 20)
    private String budgetAlertFrequency = "WEEKLY";

    @Column(nullable = false)
    private Integer budgetAlertPercentage = 80;

    @Column(length = 20)
    private String theme = "LIGHT";

    @Column(nullable = false)
    private Boolean autoCategorize = false;

    @CreationTimestamp
    @Column(updatable = false, nullable = false)
    private LocalDateTime createdAt;

    @UpdateTimestamp
    @Column(nullable = false)
    private LocalDateTime updatedAt;

    @Column(name = "deleted_at")
    private LocalDateTime deletedAt;
}

