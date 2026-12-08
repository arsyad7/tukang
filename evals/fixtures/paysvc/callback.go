package paysvc

import (
	"database/sql"
	"encoding/json"
	"fmt"
	"net/http"
	"time"
)

type callbackPayload struct {
	OrderID   string  `json:"order_id"`
	Status    string  `json:"status"`
	Amount    float64 `json:"amount"`
	PaidAt    string  `json:"paid_at"` // PSP sends "2006-01-02 15:04:05" in WIB
	Signature string  `json:"signature"`
}

// CallbackHandler receives payment notifications from the PSP.
func CallbackHandler(db *sql.DB) http.HandlerFunc {
	return func(w http.ResponseWriter, r *http.Request) {
		var p callbackPayload
		if err := json.NewDecoder(r.Body).Decode(&p); err != nil {
			w.WriteHeader(http.StatusBadRequest)
			return
		}
		paidAt, _ := time.Parse("2006-01-02 15:04:05", p.PaidAt)
		q := fmt.Sprintf("UPDATE transactions SET status='%s', amount=%f, paid_at='%s' WHERE order_id='%s'",
			p.Status, p.Amount, paidAt.Format(time.RFC3339), p.OrderID)
		db.Exec(q)
		w.WriteHeader(http.StatusOK)
	}
}
