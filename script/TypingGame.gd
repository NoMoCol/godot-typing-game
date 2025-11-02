extends Node2D

@onready var keyboard_container: VBoxContainer = $CanvasLayer/KeyboardContainer

const KEY_SIZE := Vector2(48, 48)
const COLOR_NORMAL := Color(1, 1, 1)
const COLOR_HIGHLIGHT := Color(1.0, 0.65, 0.2)

var _current_highlight: Button = null

func _ready() -> void:
	create_keyboard()
	position_keyboard()
	# Demo: 1秒后高亮"A"键
	await get_tree().create_timer(1.0).timeout
	highlight_key("A", true)


# 设置键盘居中在底部
func position_keyboard() -> void:
	var screen_size = get_viewport_rect().size
	keyboard_container.anchor_left = 0.5
	keyboard_container.anchor_right = 0.5
	keyboard_container.anchor_top = 1.0
	keyboard_container.anchor_bottom = 1.0
	keyboard_container.offset_left = -350
	keyboard_container.offset_right = 350
	keyboard_container.offset_top = -280
	keyboard_container.offset_bottom = -20
	keyboard_container.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	keyboard_container.size_flags_vertical = Control.SIZE_SHRINK_CENTER


# 构造键盘
func create_keyboard() -> void:
	# 定义各行按键
	var rows = [
		["Q","W","E","R","T","Y","U","I","O","P","[","]"],
		["A","S","D","F","G","H","J","K","L",";","'","Enter"],
		["Shift","Z","X","C","V","B","N","M",",",".","/","Shift"],
		["Space"]
	]

	# 行偏移（模仿错位键盘）
	var row_offsets = [30, 54, 0, 150]

	# 清空旧内容
	for child in keyboard_container.get_children():
		child.queue_free()

	# 逐行生成
	for i in range(rows.size()):
		var row_keys = rows[i]
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 6)
		keyboard_container.add_child(row)

		# 添加左侧空白以形成错位
		var spacer := Control.new()
		spacer.custom_minimum_size = Vector2(row_offsets[i], 0)
		row.add_child(spacer)

		for key in row_keys:
			var btn := Button.new()
			btn.text = key
			btn.focus_mode = Control.FOCUS_NONE
			btn.disabled = true
			btn.modulate = COLOR_NORMAL

			# 调整特殊键宽度
			match key:
				"Enter":
					btn.custom_minimum_size = Vector2(KEY_SIZE.x * 1.8, KEY_SIZE.y)
				"Shift":
					btn.custom_minimum_size = Vector2(KEY_SIZE.x * 1.8, KEY_SIZE.y)
				"Space":
					btn.custom_minimum_size = Vector2(KEY_SIZE.x * 8, KEY_SIZE.y)
				_:
					btn.custom_minimum_size = KEY_SIZE

			row.add_child(btn)


# 高亮某个键
func highlight_key(letter: String, blink: bool = false) -> void:
	if letter == null or letter.length() == 0:
		return
	var target := letter.substr(0, 1).to_upper()

	var found_btn: Button = null
	for child in keyboard_container.get_children():
		if child is HBoxContainer:
			for kb in child.get_children():
				if kb is Button and (kb.text.to_upper() == target or kb.text == letter):
					found_btn = kb
					break
			if found_btn != null:
				break

	_clear_current_highlight()

	if found_btn == null:
		return

	found_btn.modulate = COLOR_HIGHLIGHT
	_current_highlight = found_btn

	if blink:
		await get_tree().create_timer(0.5).timeout
		if _current_highlight == found_btn:
			found_btn.modulate = COLOR_NORMAL
			_current_highlight = null


# 清除高亮
func _clear_current_highlight() -> void:
	if _current_highlight != null and is_instance_valid(_current_highlight):
		_current_highlight.modulate = COLOR_NORMAL
		_current_highlight = null
