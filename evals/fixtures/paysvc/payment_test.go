package paysvc

import "testing"

func TestCalculateFee(t *testing.T) {
	cases := []struct {
		amount float64
		want   float64
	}{
		{100000, 700},
		{150000, 1050},
		{33333, 233},
	}
	for _, c := range cases {
		if got := CalculateFee(c.amount); got != c.want {
			t.Errorf("CalculateFee(%v) = %v, want %v", c.amount, got, c.want)
		}
	}
}
