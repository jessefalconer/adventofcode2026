# BUTTONS = File.read("day_5/sample.txt", chomp: true)
BUTTONS = File.read("day_5/input.txt", chomp: true)
  .split(" ")
  .freeze

def press_button(label)
  case label.delete_prefix("[").delete_suffix("]")
  in "oct"            then -> { _1.to_s(8).to_i }
  in "bksp"           then -> { _1 / 10 }
  in /\A\*(.+)\z/     then a = $1.to_i; -> { _1 * a }
  in /\A\/(.+)\z/     then a = $1.to_i; -> { _1 / a }
  in /\A(.+)->(.+)\z/ then a, b = $1, $2; -> { _1.to_s.gsub(a, b).to_i }
  in /\A\d+\z/        then d = $&; -> { "#{_1}#{d}".to_i }
  end
end

RESULTS = BUTTONS.map { press_button(_1) }.freeze

visited = Set[0]
queue = [0]

while (current = queue.shift)
  RESULTS.each do |fx|
    next_value = fx.call(current)
    next if next_value > 9999
    next if visited.include?(next_value)

    visited << next_value
    queue << next_value
  end
end

puts visited.sum
