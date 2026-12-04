COLOURS = %w[r o y g b v].freeze
ILLEGIBLE = "?".freeze
BARCODE = File.readlines("day_4/input.txt", chomp: true)
  .flat_map(&:chars)
  .freeze

def match?(barcode, pattern_size)
  barcode.each_with_index
    .reject { |colour, _slot| colour == ILLEGIBLE }
    .group_by { |_colour, slot| slot % pattern_size }
    .all? { |_offset, slots| slots.map(&:first).uniq.one? }
end

barcode_size = BARCODE.size
barcode_uniq = BARCODE.uniq
wildcardless_size = (barcode_uniq & COLOURS).size
pattern_min_size = [wildcardless_size, 1].max

puts (pattern_min_size..barcode_size).find { match?(BARCODE, _1) }
