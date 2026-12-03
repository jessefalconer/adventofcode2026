GRID = File.readlines("day_3/sample.txt", chomp: true).map(&:chars).freeze
GRID_WIDTH = (GRID[0].size - 1).freeze
GRID_HEIGHT = (GRID.size - 1).freeze
TREE = "#".freeze

def tree?(row, col)
  row.between?(0, GRID_HEIGHT) &&
    col.between?(0, GRID_WIDTH) &&
    GRID[row][col] == TREE
end

def ortho_square?(row, col, length)
  tree?(row, col + length) &&
    tree?(row + length, col) &&
    tree?(row + length, col + length)
end

def rotated_coords(y0, x0, length)
  (1...length).map do |y1|
    x1 = length - y1

    right_rotated  = [y0 + y1, x0 + x1]
    bottom_rotated = [y0 + x1, x0 - y1]
    diag_rotated   = [y0 + y1 + x1, x0 + x1 - y1]

    [right_rotated, diag_rotated, bottom_rotated]
  end
end

def square_search(row, col)
  found = 0
  (GRID_HEIGHT - row).times do |i|
    found += 1 if ortho_square?(row, col, i + 1)

    rotated_coords(row, col, i + 1).each do |coords|
      found += 1 if coords.all? { tree?(_1, _2) }
    end
  end

  found
end

square_count = 0

GRID.each_with_index do |row, row_y|
  row.each_with_index do |_cell, col_x|
    square_count += square_search(row_y, col_x) if tree?(row_y, col_x)
  end
end

puts square_count
