extends Node


@onready var addres = $UI/BoxContainer/VBoxContainer/LineEdit.text

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.




func _on_host_pressed() -> void:
	$server_manager.createServer()
	$UI.hide()


func _on_join_pressed() -> void:
	$server_manager.createClient(addres)
	$UI.hide()
