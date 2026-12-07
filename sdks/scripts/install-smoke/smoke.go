package main

import (
	"fmt"

	n "github.com/B4N1-com/b4n1-notary/sdks/go"
)

func main() {
	r := n.NewClient().License("status", "", false)
	if !r.OK() {
		panic(r.Stderr)
	}
	fmt.Println("ok")
}
