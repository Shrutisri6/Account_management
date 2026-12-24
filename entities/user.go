package entities

import "time"

type User struct {
	ID          int       `json:"id"`
	Email       string    `json:"email"`
	Phone       string    `json:"phone"`
	DateOfBirth time.Time `json:"date_of_birth"`
	UserType    string    `json:"user_type"`
	UserStatus  string    `json:"user_status"`
	CreatedAt   time.Time `json:"created_at"`
	UpdatedAt   time.Time `json:"updated_at"`
}
