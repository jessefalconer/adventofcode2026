puts File.readlines("day_1/sample.txt", chomp: true)
  .map(&:to_i)
  .tally
  .max_by(3) { |_, v| v }
  .map(&:first)
  .reduce(:*)
