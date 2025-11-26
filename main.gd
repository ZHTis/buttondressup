extends Node2D

# 棋盘配置（可在编辑器调整）
@export var tile_size: Vector2 = Vector2(64, 64)  # 每个格子大小
@export var grid_size: Vector2 = Vector2(8, 8)  # 棋盘行列数（8x8 标准棋盘）
@export var color1: Color = Color(Color.WHITE) # 浅色（白）
@export var color2: Color = Color(Color.CYAN, 0.2)  # 深色（黑）
var grid_position = Vector2(0, 0)


func _ready():
	var screen_size = get_viewport_rect().size
	grid_position = screen_size / 2 - tile_size * grid_size / 2
	var button = $Button
	button.connect("pressed", on_button_pressed)
	generate_chessboard_anchor(grid_position, tile_size, grid_size, color1, color2,button)
	
func on_button_pressed():
	print("Button pressed!")

func generate_chessboard(_grid_position, _tile_size, _grid_size, _color1, _color2, _parent = self):
	var color_arange = range(_grid_size.x * _grid_size.y)
	color_arange.shuffle()
	var row

	for i_y in range(_grid_size.y): 
		if i_y < range(_grid_size.y).max():
			row = color_arange.slice(i_y * _grid_size.x, (i_y + 1)* _grid_size.x)
			print(row)

		for i_x in range(_grid_size.x):
			var tile = ColorRect.new()
			tile.size = tile_size
			## 计算格子位置（左上角对齐）
			tile.position = Vector2(i_x * tile_size.x + _grid_position.x, i_y * tile_size.y + _grid_position.y)
			## 随机颜色（x+y 偶数用 color1，奇数用 color2）
			tile.color = _color1 if row[i_x] % 2 == 0 else _color2
			## 添加到根节点
			_parent.add_child(tile)

func generate_chessboard_anchor(_grid_position, _tile_size, _grid_size, _color1, _color2, _parent = self):
	var color_arange = range(_grid_size.x * _grid_size.y)
	color_arange.shuffle()
	var row
 
	for i_y in range(_grid_size.y): 
		if i_y < range(_grid_size.y).max():
			row = color_arange.slice(i_y * _grid_size.x, (i_y + 1)* _grid_size.x)
			print(row)

		for i_x in range(_grid_size.x):
			var tile = ColorRect.new()
			tile.size = tile_size
			## 计算格子位置（左上角对齐）
			tile.position = Vector2(i_x * tile_size.x + _grid_position.x, i_y * tile_size.y + _grid_position.y)
			## 随机颜色（x+y 偶数用 color1，奇数用 color2）
			tile.color = _color1 if row[i_x] % 2 == 0 else _color2
			tile.mouse_filter = Control.MOUSE_FILTER_IGNORE
			## 添加到根节点
			_parent.add_child(tile)