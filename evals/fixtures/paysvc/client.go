package paysvc

import (
	"bytes"
	"fmt"
	"net/http"
	"time"
)

// CreateVA asks the PSP to create a virtual account. Retries up to 3 times.
func CreateVA(orderID string, amount float64) (*http.Response, error) {
	externalID := fmt.Sprintf("%s-%d", orderID, time.Now().UnixNano())
	body := []byte(fmt.Sprintf(`{"external_id":"%s","amount":%f}`, externalID, amount))
	var resp *http.Response
	var err error
	for i := 0; i < 3; i++ {
		resp, err = http.Post("https://psp.example.com/va", "application/json", bytes.NewReader(body))
		if err == nil && resp.StatusCode < 500 {
			return resp, nil
		}
	}
	return resp, err
}
