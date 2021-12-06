package main

import (
	"fmt"
	"io"
	"os"
	"gonum.org/v1/gonum/mat"
)

func main() {
	infile := "06.in"
	if len(os.Args) == 2 && os.Args[1] == "test" {
		infile = "test.in"
	}
	in, _ := os.Open(infile)

	var v [9]int
	for {
		_, err := fmt.Fscanf(in, "%d,", &i)
		if err == io.EOF {
			break
		}
		v[i]++
	}

	V := mat.NewDense(9, 1, v)
	A := mat.NewDense(9, 9, []float64{
		0,1,0,0,0,0,0,0,0,
		0,0,1,0,0,0,0,0,0,
		0,0,0,1,0,0,0,0,0,
		0,0,0,0,1,0,0,0,0,
		0,0,0,0,0,1,0,0,0,
		0,0,0,0,0,0,1,0,0,
		1,0,0,0,0,0,0,1,0,
		0,0,0,0,0,0,0,0,1,
		1,0,0,0,0,0,0,0,0
	})
	Vt := mat.Mul(mat.Pow(A, 18), V)
	println(mat.Sum(Vt))
	fmt.Println(Vt)
}
