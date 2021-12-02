package main

import (
	"fmt"
	"io"
	"os"
)

func main() {
	in, _ := os.Open("01.in")
	var depth [3]int
	var old int
	var i, count int

	for {
		_, err := fmt.Fscanf(in, "%d\n", &depth[i % 3])
		if err == io.EOF {
			break
		}
		w := depth[0] + depth[1] + depth[2]
		if i >= 3 && w > old {
			count++
		}
		i++
		old = w
	}
	println(count)
}
