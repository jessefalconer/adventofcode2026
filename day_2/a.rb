PATTERN = %w[r o y g b v].freeze
SIZE = PATTERN.size.freeze
PATH = ["r"] + File.read("day_2/sample.txt").chomp.chars.freeze
positions = PATH.map { PATTERN.index(_1) }
circuit_distance = positions.each_cons(2).count { _2 <= _1 } * SIZE

puts circuit_distance + positions.last
