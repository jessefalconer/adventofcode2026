COLOURS = %w[r o y g b v].freeze
ILLEGIBLE = "?".freeze
BARCODES = File.readlines("day_4/input.txt", chomp: true)
  .map(&:chars)
  .freeze
counts = 0

def match?(barcode, pattern_size)
  barcode.each_with_index
    .reject { |colour, _slot| colour == ILLEGIBLE }
    .group_by { |_colour, slot| slot % pattern_size }
    .all? { |_offset, slots| slots.map(&:first).uniq.one? }
end

BARCODES.each do |barcode|
  barcode_size = barcode.size
  barcode_uniq = barcode.uniq
  wildcardless_size = (barcode_uniq & COLOURS).size
  pattern_min_size = [wildcardless_size, 1].max

  counts += (pattern_min_size..barcode_size).find { match?(barcode, _1) }
end

puts counts
