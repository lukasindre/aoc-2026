def generate_grid
  input = File.readlines("input.txt").map { |l| l.strip }
  input.map { |l| l.split("") }
end

# From the given current position, go down the row.  When you hit a `#`,
# calc the distance from the starting point to it, then check the corresponding
# coordinates that same distance down in rows, w/ the horizontal index
# corresponding to the coordinates on your current row.
def has_square?(grid, row_index, left_index, right_index)
  # if the distance between left is greater than the row_index to the bottom
  # row, we have an index error and no square is possible.  Otherwise, if 
  # work from left to right, top to bottom, we only have to work in that 
  # direction
  
  # make sure you either absolute value this, or pay attention to how I said
  # you only have to work in one direction, so it has to be fight minus left.
  # :facepalm:
  side_length = right_index - left_index

  begin
    bottom_row_index = row_index + side_length
    bottom_row = grid[bottom_row_index]
    return bottom_row[left_index] == "#" && bottom_row[right_index] == "#"
  rescue StandardError => exception
    return false
  end
end


grid = generate_grid
total_trees = 0

grid.each_with_index do |thing, index|
  # find all the indices of `#` occurrences in the row.  Then, w/ all the 
  # combinations of pairs of 2, check for squares.
  tree_indices = thing.each_index.select { |i| thing[i] == "#" }
  potential_trees = tree_indices.combination(2).to_a
  potential_trees.each do |left, right|
    if has_square?(grid, index, left, right)
      total_trees += 1
    end
  end
end
puts total_trees

# part 2 can be solved with some vector math.  The solution would be something
# like getting all of the `comtination(2)` of every single tree in the grid.  
# Then, you could get the vector of those two points, and construct a square
# in the grid by rotating the vector at those points.  Then, you have all 4 
# corners of the square you can check against `#`.
