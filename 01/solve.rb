def tally_ids(ids)
  # flip the -v to v for desc,asc sort.  Would parameterize
  # this for p1 vs p2, but its easy enough to flip.
  ids.tally.sort_by { |k, v| v }.to_h
end

def get_most_frequent(ids, amount)
  ids.first(amount).to_h
end

def multiply_ids(ids)
  ids.map { |k, v| k.to_i }.reduce(:*)
end


lines = File.readlines("input.txt", chomp: true)
tallies = tally_ids(lines)
most_frequent = get_most_frequent(tallies, 3)
answer = multiply_ids(most_frequent)
puts(answer)

