require 'pp'

waypoints = {
  r: {6 => :r, 5 => :v, 4 => :b, 3 => :g, 2 => :y, 1 => :o},
  o: {6 => :o, 5 => :r, 4 => :v, 3 => :b, 2 => :g, 1 => :y},
  y: {6 => :y, 5 => :o, 4 => :r, 3 => :v, 2 => :b, 1 => :g},
  g: {6 => :g, 5 => :y, 4 => :o, 3 => :r, 2 => :v, 1 => :b},
  b: {6 => :b, 5 => :g, 4 => :y, 3 => :o, 2 => :r, 1 => :v},
  v: {6 => :v, 5 => :b, 4 => :g, 3 => :y, 2 => :o, 1 => :r}
}

distance = 0
current_waypoint = :r

steps = File.open('input.txt').map(&:chomp)[0].split('').map(&:to_sym).tally

while !steps.empty? do
  waypoint = waypoints[current_waypoint]
  6.downto(1) do |step|
    highest_next = waypoint[step]
    if steps[highest_next]
      current_waypoint = highest_next
      distance += step
      steps[highest_next] -= 1
      steps.delete(highest_next) if steps[highest_next] == 0
      break
    end
  end
end

pp distance
