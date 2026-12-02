PATTERN = %w[r o y g b v] * 2

def find_next_waypoint_distance(pattern, current_waypoint, next_waypoint)
  # given your current position, find the next occurence of next_waypoint,
  # and grab the distance for that from the current way point.  Return the 
  # distance, and the resulting waypoint.  At most, you'll only need to keep
  # track of 2x of the pattern, say if you are traveling from `v` to `v`.  So,
  # we can use `.cycle(2)` pretty reliably here, I think.
  # 
  # Just kidding, just do PATTERN * 2, so you don't have to deal
  # with the yielded iterator
  #
  # Find the current waypoint index, and remove everything before it,
  # so you don't have to deal with negative traversal.

  # should parametrize current index for performance, default to nil, otherwise
  # this function should return the resulting index to pass in to the next
  # call of this
  current_index = pattern.find_index(current_waypoint)
  road = pattern.slice((current_index + 1)..)
  next_waypoint_index = road.find_index(next_waypoint)
  # tricky + 1 here, took me 25 minutes of puts statements.
  [next_waypoint_index + 1, next_waypoint]
end

input = File.read("input.txt").strip
total_distance = 0
starting_point = "r"


input.each_char do |char|
  distance, starting_point = find_next_waypoint_distance(PATTERN, starting_point, char)
  total_distance += distance
end

puts total_distance


def puzzle_two_program_normalization
  # This should sort all characters by most occuring to least occurring.
  # Since we start with `r`, the resulting program should group all of the
  # `r`s at the beginning.
  input = File.read("input.txt").strip
  sorted = input.split("").tally.sort { |k, v|  -v }.to_h
  sorted = sorted.slice("r").merge(sorted)
  result_string = ""

  # this gets the grouping right.  However, now i need to figure out how to
  # determine the hop from r to X that is the biggest, and from X to Y.
  # For example, o -> y isn't as large as o -> v.
  sorted.each do |k, v|
    result_string << (k * v)
  end
end



# first test case passes, the other 2 miss by a being short 6 points...
