extends Node2D

@onready var countdown_label = $Label
@onready var player = $Player


func _process(_delta: float) -> void:
	# Reference shoot timer from player node
	var timer = player.get_node("Timer")
	
	# Update UI label based on timer status
	if timer.is_stopped():
		countdown_label.text = "Shoot!"
	else:
		# Show remaining cooldown time
		countdown_label.text = str(int(ceil(timer.time_left)))
		

# Called when bullet signal is received
func _on_bullet_hit_target() -> void:
	print("Target hit! Changing scene...")
	# Use call_deferred for safe transition to End scene
	get_tree().change_scene_to_file.call_deferred("res://Scenes/End.tscn")
