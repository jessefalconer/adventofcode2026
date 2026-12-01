puts File.readlines("sample.txt", chomp: true)
  .map(&:to_i)
  .tally
  .max_by(3) { _2 }
  .map(&:first)
  .reduce(:*)
