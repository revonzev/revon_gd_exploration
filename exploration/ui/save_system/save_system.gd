extends Control


var save_system_example_data: SaveSystemExampleData = SaveSystemExampleData.new()

@onready var save_path: String = Global.data_location() + "save_system_example_data.tres"


func _ready() -> void:
	_on_load_button_pressed()


func _on_save_button_pressed() -> void:
	save_system_example_data.text = %LineEdit.text
	Util.save_data(save_system_example_data, save_path)


func _on_load_button_pressed() -> void:
	var new_data: SaveSystemExampleData = Util.load_data(save_path)
	if new_data:
		save_system_example_data = new_data
	%LineEdit.text = save_system_example_data.text
