package main

import (
	"fmt"
	"io"
	"os"
)

func main() {
	in, _ := os.Open("02.in")
	var dir string
	var off int
	x := 0
	y := 0
	
	for {
		_, err := fmt.Fscanf(in, "%s %d\n", &dir, &off)
		if err == io.EOF {
			break
		}
		switch (dir) {
		case "forward": x += off
		case "up": y -= off
		case "down": y += off
		}
	}
	println(x, y, x*y)
}
