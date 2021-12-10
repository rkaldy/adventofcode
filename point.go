package main

type Point struct {
	X int
	Y int
}

var dirs = []Point{ Point{1, 0}, Point{0, 1}, Point{-1, 0}, Point{0, -1} }

func (p *Point) Add(q Point) {
	p.X += q.X
	p.Y += q.Y
}

func (p Point) Dir(d int) (ret Point) {
	ret.X = p.X + dirs[d].X
	ret.Y = p.Y + dirs[d].Y
	return
}
