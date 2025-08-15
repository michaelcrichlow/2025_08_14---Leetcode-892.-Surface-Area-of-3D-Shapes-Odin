/*
Leetcode 892. Surface Area of 3D Shapes 

You are given an n x n grid where you have placed some 1 x 1 x 1 cubes. 
Each value v = grid[i][j] represents a tower of v cubes placed on top of cell (i, j). 
After placing these cubes, you have decided to glue any directly adjacent cubes to each other, 
forming several irregular 3D shapes. Return the total surface area of the resulting shapes. 
Note: The bottom face of each shape counts toward its surface area. 

Example 1: Input: grid = [[1,2],[3,4]]             Output: 34 
Example 2: Input: grid = [[1,1,1],[1,0,1],[1,1,1]] Output: 32 
Example 3: Input: grid = [[2,2,2],[2,1,2],[2,2,2]] Output: 46
*/

package test

import "core:fmt"
print :: fmt.println

main :: proc() {
    print(surface_area({{1,2}, {3,4}}))
    print(surface_area({{1,1,1}, {1,0,1}, {1,1,1}}))
    print(surface_area({{2,2,2}, {2,1,2}, {2,2,2}}))

    // OUTPUT:
    // 34
    // 32
    // 46
}

// copilot solution (I wasn't sure what to do here)
// Average Time in Debug Build:      413 ns
// Average Time in Optimized Build:   55 ns
surface_area :: proc(grid: [][]int) -> int {
    n := len(grid)
    total := 0

    for i in 0 ..< n {
        for j in 0 ..< n {
            v := grid[i][j]
            if v == 0 {
                continue
            }

            total += v * 6
            total -= (v - 1) * 2

            if i + 1 < n {
                total -= 2 * min(v, grid[i+1][j])
            }
            if j + 1 < n {
                total -= 2 * min(v, grid[i][j+1])
            }
        }
    }

    return total
}

