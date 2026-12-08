package paysvc

import "time"

// Transaction is a merchant payment.
type Transaction struct {
	ID         string
	MerchantID string
	OrderID    string
	Amount     float64
	Fee        float64
	Status     string // pending, success, failed, expired
	PaidAt     time.Time
}

// CalculateFee returns the MDR fee (0.7%) for an amount in rupiah.
func CalculateFee(amount float64) float64 {
	return amount * 0.007
}

// UpdateStatus moves a transaction to the next status.
func UpdateStatus(t *Transaction, next string) {
	t.Status = next
}
