package main

import (
	"fmt"
	"io"
	"os"
)

func main() {
	in, _ := os.Open("01.in")
	var depth int
	var old int
	var count int

	old = -1
	for {
		_, err := fmt.Fscanf(in, "%d\n", &depth)
		if err == io.EOF {
			break
		}
		if old != -1 && depth > old {
			count++
		}
		old = depth
	}
	print(count)
}
