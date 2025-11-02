extends VBoxContainer
func _ready():
	# 获取你创建的VBoxContainer
	var keyboard_container = $KeyboardContainer
	# 设置VBoxContainer的对齐方式（让键盘居中）
	keyboard_container.alignment = VBoxContainer.ALIGN_CENTER
	keyboard_container.custom_minimum_size = Vector2(1000, 300)  # 可根据屏幕调整整体大小
	
	# 循环生成每行按键
	for row in key_rows:
		var row_container = HBoxContainer.new()
		row_container.spacing = 8  # 按键之间的间距
		keyboard_container.add_child(row_container)
		
		# 生成该行的每个按键
		for key_text in row:
			var key_node = create_key(key_text)
			row_container.add_child(key_node)
			
func _input(event: InputEvent):
	# 只处理键盘按键事件
	if event is InputEventKey:
		var key_code = event.keycode
		var key_text = ""
		
		# 映射键盘码到显示的字符（只处理我们关心的键）
		match key_code:
			KEY_Q: key_text = "Q"
			KEY_W: key_text = "W"
			KEY_E: key_text = "E"
			# ... 这里需要补全所有字母键的映射（A-Z，参考上面的key_rows）
			KEY_SPACE: key_text = "空格"
			KEY_ENTER: key_text = "回车"
		
		# 如果是我们定义的按键，处理高亮
		if key_text != "":
			var key_node = $KeyboardContainer.get_node_or_null("HBoxContainer/" + "Key_" + key_text)
			if key_node:
				var background = key_node.get_child(0)  # 获取ColorRect背景
				if event.pressed:  # 按键按下时
					background.color = Color(0.7, 1, 0.7)  # 浅绿色反馈
				else:  # 按键松开时恢复原色
					background.color = key_node.get_meta("original_color")
# 高亮目标按键（比如练习时提示要按哪个键）
func highlight_target_key(target_text: String):
	# 先取消所有按键的高亮
	for row_container in $KeyboardContainer.get_children():
		for key_node in row_container.get_children():
			var background = key_node.get_child(0)
			background.color = key_node.get_meta("original_color")
	
	# 高亮目标按键
	var key_node = $KeyboardContainer.get_node_or_null("HBoxContainer/" + "Key_" + target_text)
	if key_node:
		var background = key_node.get_child(0)
		# 用Tween做闪烁动画
		var tween = Tween.new()
		add_child(tween)
		tween.interpolate_property(
			background, "color",
			Color(1, 0.9, 0.7),  # 浅橙色
			key_node.get_meta("original_color"),
			0.5,  # 动画时长0.5秒
			Tween.TRANS_SINE, Tween.EASE_IN_OUT
		)
		tween.set_loop(true)  # 循环闪烁
		tween.start()
