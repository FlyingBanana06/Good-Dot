extends CharacterBody2D

# Assign Bullet.tscn in the Inspector
@export var bullet_scene: PackedScene

# Node references
@onready var bullet_spawn = $BulletSpawn
@onready var shoot_timer = $Timer

const SPEED = 200.0
var can_shoot: bool = true


func _ready() -> void:
	# Configure cooldown timer
	shoot_timer.wait_time = 3.0
	shoot_timer.one_shot = true
	# Connect timer signal to handle shooting cooldown
	shoot_timer.timeout.connect(_on_timer_timeout)


func _physics_process(_delta: float) -> void:
	# Handle 8-way movement input
	var x_direction := Input.get_axis("ui_left", "ui_right")
	var y_direction := Input.get_axis("ui_up", "ui_down")	

	if x_direction or y_direction:
		velocity.x = x_direction * SPEED
		velocity.y = y_direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.y = move_toward(velocity.y, 0, SPEED)

	move_and_slide()

	# Handle shooting input (Spacebar)
	if Input.is_action_just_pressed("ui_accept") and can_shoot:
		shoot()
		

func shoot() -> void:
	if bullet_scene == null:
		return

	# 1. Instantiate the bullet
	var bullet = bullet_scene.instantiate()
	
	# 2. Add bullet to the Level scene
	get_parent().add_child(bullet)
	
	# 3. Set bullet starting position to the spawn marker
	bullet.global_position = bullet_spawn.global_position
	
	# 4. If hit, connect bullet signal to Level for target hit detection
	if get_parent().has_method("_on_bullet_hit_target"):
		bullet.bullet_hit_target.connect(get_parent()._on_bullet_hit_target)
	
	# 5. Start cooldown
	can_shoot = false
	shoot_timer.start()


func _on_timer_timeout() -> void:
	# Reset shooting ability after the timer finishes
	can_shoot = true
