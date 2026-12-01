require 'pp'
pp File.open('input.txt').
  map(&:to_i).
  tally.
  to_a.
  sort_by{|t| t[1]}.
  reverse.
  take(3).
  reduce(1) {|total, part| total * part[0]}
