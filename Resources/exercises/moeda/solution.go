package main

import "fmt"

// Centavos é um valor em dinheiro, contado em centavos.
type Centavos int

// String mostra o valor como R$ 12,34.
func (c Centavos) String() string {
	return fmt.Sprintf("R$ %d,%02d", int(c)/100, int(c)%100)
}
