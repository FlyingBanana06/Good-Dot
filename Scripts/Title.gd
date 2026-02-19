extends Control


func _on_button_pressed() -> void:
	# Switch to Level scene
	get_tree().change_scene_to_file("res://Scenes/Level.tscn")
