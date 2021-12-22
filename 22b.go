package main

import (
	"fmt"
	"io"
	"os"
//	"sort"
//	"github.com/yourbasic/bit"
)

type Coord [3]int

type Cube struct {
	from Coord
	to Coord
	on bool
}

type Rank struct {
	value int
	rank int
}


func main() {
	infile := "22.in"
	if len(os.Args) == 2 && os.Args[1] == "test" {
		infile = "22.test.in"
	}
	in, _ := os.Open(infile)
	
	reactor := make([]Cube, 0)
	for {
		var action string
		var cube Cube
		_, err := fmt.Fscanf(in, "%s x=%d..%d,y=%d..%d,z=%d..%d\n", &action, &cube.from[0], &cube.to[0], &cube.from[1], &cube.to[1], &cube.from[2], &cube.to[2])
		if err == io.EOF {
			break
		}
		cube.on = (action == "on")
		reactor = append(reactor, cube)
	}
	fmt.Println(reactor)
}
