GRID = File.readlines("day_3/input.txt", chomp: true).map(&:chars).freeze
GRID_WIDTH = (GRID[0].size - 1).freeze
GRID_HEIGHT = (GRID.size - 1).freeze
TREE = "#".freeze

def tree?(row, col)
  GRID[row][col] == TREE
end

def square?(row, col, length)
  tree?(row, col + length) &&
    tree?(row + length, col) &&
    tree?(row + length, col + length)
end

def square_search(row, col)
  search_width = [GRID_WIDTH - col, GRID_HEIGHT - row].min
  return 0 unless search_width.positive?

  found = 0
  search_width.times do |i|
    found += 1 if square?(row, col, i + 1)
  end

  found
end

square_count = 0

GRID.each_with_index do |row, row_y|
  next if row_y == GRID_HEIGHT

  row.each_with_index do |_cell, col_x|
    next if col_x == GRID_WIDTH

    square_count += square_search(row_y, col_x) if tree?(row_y, col_x)
  end
end

puts square_count
