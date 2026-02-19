extends Area2D

const SPEED = 400.0
signal bullet_hit_target


func _ready() -> void:
	# Connect collision signal to handler function
	body_entered.connect(_on_body_entered)
	

func _process(delta: float) -> void:
	# Move left
	position.x -= SPEED * delta
	

func _on_body_entered(body: Node2D) -> void:
	# Detect collision with "Target" node
	if body.name == "Target":
		bullet_hit_target.emit()
		# Use call_deferred to safely remove the bullet during physics callback
		queue_free.call_deferred()
		

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	# Clean up the bullet when it leaves screen
	queue_free()
