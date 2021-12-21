package main

import (
	"fmt"
	"os"
)

const MaxScore = 21
const BoardSize = 10
type Universe [(MaxScore+1) * BoardSize][(MaxScore+1) * BoardSize]int

func main() {
	infile := "21.in"
	if len(os.Args) == 2 && os.Args[1] == "test" {
		infile = "21.test.in"
	}
	in, _ := os.Open(infile)

	var u Universe
	var i1, p1, i2, p2 int
	fmt.Fscanf(in, "Player %d starting position: %d\n", &i1, &p1)
	fmt.Fscanf(in, "Player %d starting position: %d\n", &i2, &p2)
	u[p1-1][p2-2] = 1

main:
	for {
		var v Universe
		var p, s, np, ns [2]int
		for i := 0; i < 2; i++ {
			for s[0] := 0; s[0] <= MaxScore; s[0]++ {
				for p[0] := 1; p[0] <= BoardSize; p[0]++ {
					for s[1] := 0; s[1] < MaxScore; s[1]++ {
						for p[1] := 1; p[1] <= BoardSize; p[1]++ {
							uc := u[s[0]*BoardSize + p[0]-1][s[1]*BoardSize + p[1]-1]
							if s[i] == MaxScore {
								v[s[0]*BoardSize + p[0]-1][s[1]*BoardSize + p[1]-1] += uc
							} else {
								for d := 1; d <= 3; d++ {
									np[i] = (p[i] + d - 1) % BoardSize + 1
									np[1-i] = p[1-i]
									ns[i] = s[i] + np[i]
									ns[1-i] = s[1-i]

								}
							}
						}
					}
				}
			}
		}
		for i = 0; i < 2; i++ {
			for j := 0; j < 3; j++ {
				rolls++
				p[i] += rolls
			}
			p[i] = (p[i] - 1) % 10 + 1
			score[i] += p[i]
			if score[i] >= 1000 {
				break main
			}
		}
	}
	println(rolls * score[1-i])
}
