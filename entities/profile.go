package entities

import "time"

type Profile struct {
	ID          int       `json:"id"`
	UserId      int       `json:"user_id"`
	ProfileName string    `json:"profile_name"`
	CreatedAt   time.Time `json:"created_at"`
	UpdatedAt   time.Time `json:"updated_at"`
}
