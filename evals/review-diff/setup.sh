#!/usr/bin/env bash
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cp -R "$here/../fixtures/paysvc/." .
cat > status.go <<'GO'
package paysvc

import "errors"

var ErrTerminal = errors.New("transaction is in a terminal state")

func isTerminal(s string) bool { return s == "success" || s == "failed" || s == "expired" }

// Transition moves t to next unless t is terminal.
func Transition(t *Transaction, next string) error {
	if isTerminal(t.Status) {
		return ErrTerminal
	}
	t.Status = next
	return nil
}
GO
git init -q && git -c user.email=e@x -c user.name=eval add -A && git -c user.email=e@x -c user.name=eval commit -qm "base"
cat > status.go <<'GO'
package paysvc

import "errors"

var ErrTerminal = errors.New("transaction is in a terminal state")

func isTerminal(s string) bool {
	return s == "success" || s == "failed" || s == "expired" || s == "refunded"
}

// Transition moves t to next unless t is terminal. Refunds are allowed after a terminal state.
func Transition(t *Transaction, next string) error {
	if isTerminal(t.Status) && next != "refunded" {
		return ErrTerminal
	}
	t.Status = next
	return nil
}

// Refund refunds amount from t.
func Refund(t *Transaction, amount float64) error {
	if err := Transition(t, "refunded"); err != nil {
		return err
	}
	t.Amount = t.Amount - amount
	return nil
}
GO
