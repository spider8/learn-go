package main

import "fmt"

// Cents is an amount of money, counted in cents.
type Cents int

// String shows the amount as $12.34.
func (c Cents) String() string {
	return fmt.Sprintf("$%d.%02d", int(c)/100, int(c)%100)
}
