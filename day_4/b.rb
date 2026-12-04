COLOURS = %w[r o y g b v].freeze
ILLEGIBLE = "?".freeze
BARCODE = File.readlines("day_4/input.txt", chomp: true)
  .flat_map(&:chars)
  .freeze

def match?(barcode, pattern_size)
  barcode.each_with_index
    .reject { |colour, _| colour == ILLEGIBLE }
    .group_by { |_, slot| slot % pattern_size }
    .all? { |_, slots| slots.map(&:first).uniq.one? }
end

wildcardless_size = (BARCODE.uniq & COLOURS).size
pattern_min_size = [wildcardless_size, 1].max

puts (pattern_min_size..BARCODE.size).find { match?(BARCODE, _1) }
