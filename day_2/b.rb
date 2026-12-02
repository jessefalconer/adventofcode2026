PATTERN = %w[r o y g b v].freeze
SIZE = PATTERN.size.freeze
PATH = (["r"] + File.read("day_2/sample.txt").chomp.chars).tally.freeze
MAX_PATH = %w[r v b g y o].map { _1 * PATH[_1] if PATH[_1] }.join.split("").freeze
positions = MAX_PATH.map { PATTERN.index(_1) }
circuit_distance = positions.each_cons(2).count { _2 <= _1 } * SIZE

puts circuit_distance + positions.last
