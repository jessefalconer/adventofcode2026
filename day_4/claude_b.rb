COLOURS = %w[r o y g b v].freeze
ILLEGIBLE = "?".freeze
BARCODE = File.readlines("day_4/input.txt", chomp: true)
  .flat_map(&:chars)
  .freeze

KNOWN_SLOTS = BARCODE.each_with_index
  .reject { |colour, _| colour == ILLEGIBLE }
  .freeze

def match?(pattern_size)
  first_colours = Array.new(pattern_size)
  KNOWN_SLOTS.all? { |colour, slot| (first_colours[slot % pattern_size] ||= colour) == colour }
end

wildcardless_size = (BARCODE.uniq & COLOURS).size
pattern_min_size = [wildcardless_size, 1].max

puts (pattern_min_size..BARCODE.size).find { match?(_1) }
