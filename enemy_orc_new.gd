extends CharacterBody2D

@export var speed := 60
@export var gravity := 1000

var direction := -1 # -1 kiri, 1 kanan
var can_turn := true

@onready var ray = $RayCast2D
@onready var anim = $Enemy_animated

func _ready() -> void: 
	anim.play("walk")

func _physics_process(delta):
	# Gravitasi
	if not is_on_floor():
		velocity.y += gravity * delta
	else:
		velocity.y = 0

	# Gerak kiri / kanan
	velocity.x = direction * speed

	move_and_slide()

	check_turn()
	update_visual()


# Balik arah
func check_turn():
	
	ray.target_position.x = abs(ray.target_position.x) * direction

	if is_on_floor() and can_turn:
		if not ray.is_colliding() or is_on_wall():
			direction *= -1
			can_turn = false
			await get_tree().create_timer(0.2).timeout
			can_turn = true


# Flip
func update_visual():
	# Flip sprite
	if velocity.x != 0:
		anim.flip_h = velocity.x > 0

	# Animasi Jalan
		if abs(velocity.x) > 5:
			if anim.animation != "walk":
				anim.play("walk")
		else:
			if anim.animation != "idle":
				anim.play("idle")
