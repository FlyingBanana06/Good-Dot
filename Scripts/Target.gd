extends CharacterBody2D

@export var speed := 300
var direction := 1  # 1 for Down, -1 for Up


func _physics_process(_delta: float) -> void:
	velocity.y = speed * direction
	move_and_slide()

	# Reverse direction when hitting a ceiling or floor
	if is_on_ceiling() or is_on_floor():
		direction *= -1
