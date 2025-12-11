require 'pp'

junctions = File.open('input.txt').map { |coords|
  coords.split(',').map(&:to_i)
}

distances = junctions.combination(2).map{ |pair|
  l = pair[0]
  r = pair[1]
  distance = Math.sqrt(((l[0] - r[0])**2 + (l[1] - r[1])**2 + (l[2] - r[2])**2))
  [pair, distance]
}.sort_by{|d| d[1]}

circuits = junctions.map{|j| [j] }

distances.take(1000).each do |shortest|
  l = shortest[0][0]
  r = shortest[0][1]
  l_index = circuits.find_index{|c| c.include?(l)}
  l_circuit = circuits.delete_at(l_index)
  r_index = circuits.find_index{|c| c.include?(r)}
  if r_index.nil?
    circuits << l_circuit
  else
    r_circuit = circuits.delete_at(r_index)
    circuits << l_circuit + r_circuit
  end
end

pp circuits.map(&:length).sort.reverse[0..2].inject(&:*)
