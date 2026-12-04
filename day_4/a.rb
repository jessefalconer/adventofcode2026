COLOURS = %w[r o y g b v].freeze
ILLEGIBLE = "?".freeze
BARCODES = File.readlines("day_4/sample.txt", chomp: true).map(&:chars).freeze
counts = 0

# probably useless because trailing/partial patterns will be included
def possible_denominators(n)
  (1..n).select { (n % _1).zero? }.reverse
end

BARCODES.each do |barcode|
  barcode_size = barcode.size
  barcode_uniq = barcode.uniq
  pattern_min_size = (barcode_uniq & COLOURS).size
  barcode_wildcard = barcode_uniq.include?(ILLEGIBLE)
  barcode_wildcard_slots = barcode.count(ILLEGIBLE)
  pattern = barcode.join[/\A(.+?)\1+/, 1] || barcode.join

  if barcode_wildcard
    #
  elsif pattern.chars == barcode_uniq
    counts += pattern.size
  else
    #
  end
end

puts counts
