extends Control


func _on_return_button_pressed() -> void:
	# Return to title
	get_tree().change_scene_to_file("res://Scenes/Title.tscn")


func _on_quit_button_pressed() -> void:
	# Close game
	get_tree().quit()
