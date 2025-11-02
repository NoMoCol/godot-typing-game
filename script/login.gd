extends Button

@export_node_path var number_input_path:NodePath
@export_node_path var status_path:NodePath

var number_input: LineEdit
var status:Label

func _ready() -> void:
	number_input = get_node(number_input_path)
	status = get_node(status_path)
	self.pressed.connect(_on_button_pressed)
	
func _on_button_pressed():
	var student_name = number_input.text.strip_edges()
	status.text = student_name
	
