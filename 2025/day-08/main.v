module main
import os
import strconv
import math
import datatypes
import arrays

struct Wire {
	i int
	j int
	k i64  // distance
}
fn main() {
	lines := os.read_lines(os.args[1])!.map(it.split(",").map(strconv.atoi64(it)!))
	n_wires := strconv.atoi(os.args[2])!
	mut d := []Wire{}
	for i in 0..lines.len {
		for j in i+1..lines.len {
			d << Wire{i, j, (
				math.square(lines[i][0] - lines[j][0]) + 
				math.square(lines[i][1] - lines[j][1]) + 
				math.square(lines[i][2] - lines[j][2]))}
		}
	}
	d.sort(a.k < b.k)
	// PART 1
	{
		mut gg := map[int]datatypes.Set[int]{}
		for w in d[0..n_wires] {
			gg[w.i] = datatypes.Set[int]{}
			gg[w.i].add(w.i)
			gg[w.j] = datatypes.Set[int]{}
			gg[w.j].add(w.j)
		}
		for w in d[0..n_wires] {
			mut g_i := w.i
			mut g_j := w.j
			for g in gg.keys() {
				if gg[g].exists(w.i) {
					g_i = g
				}
				if gg[g].exists(w.j) {
					g_j = g
				}
			}
			if g_i == g_j {
				continue
			}
			// union
			gg[g_i].add_all(gg[g_j].array())
			gg.delete(g_j)
		}
		part1 := arrays.fold(gg.values().map(i64(it.size())).sorted(a > b)[0..3], i64(1), fn (a i64, b i64) i64 {return a*b})
		println('PART1 ${part1}')
	}
	// PART 2
	{
		mut gg := map[int]datatypes.Set[int]{}
		for w in d {
			mut g_i := w.i
			mut g_j := w.j
			for g in gg.keys() {
				if gg[g].exists(w.i) {
					g_i = g
				}
				if gg[g].exists(w.j) {
					g_j = g
				}
			}
			if g_i == g_j {
				continue
			}
			if !(g_i in gg) {
				gg[g_i] = datatypes.Set[int]{}
				gg[g_i].add(w.i)
			}
			if !(g_j in gg) {
				gg[g_j] = datatypes.Set[int]{}
				gg[g_j].add(w.j)
			}
			// union
			gg[g_i].add_all(gg[g_j].array())
			gg.delete(g_j)
			if gg.values()[0].size() == lines.len {
				part2 := lines[w.i][0] * lines[w.j][0]
				println('PART2 ${part2}')
				break
			}
		}
	}
}
