extends CharacterBody2D

@export var SPEED = 250
@export var JUMP_FORCE = -400
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

var current_dir = "none"
@onready var anim = $AnimatedSprite2D
@onready var footstep = $FootStep

func _ready() -> void:
	anim.play("idle_noSword")

func _physics_process(delta: float) -> void:
	player_movement(delta)
	if velocity.x != 0 and is_on_floor():
		if not footstep.playing:
			footstep.play()
	else:
		footstep.stop()
		
func player_movement(delta):
	var moving = false
	
	# Gravitasi
	if not is_on_floor():
		velocity.y += gravity * delta
	
	# Lompat
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_FORCE
	
	# Gerak Kiri - kanan
	if Input.is_action_pressed("right"):
		current_dir = "right_walk"
		velocity.x = SPEED
		moving = true
		
	elif Input.is_action_pressed("left"):
		current_dir = "left_walk"
		velocity.x = -SPEED
		moving = true
		
	else:
		velocity.x = 0
	
	play_anim(moving)

func play_anim(moving):
	# kanan
	if current_dir == "right_walk":
		anim.flip_h = false
		if not is_on_floor():
			anim.play("jump")
		elif moving:
			if anim.animation != "run":
				anim.play("run")
		else:
			if anim.animation != "idle_noSword":
				anim.play("idle_noSword")

	# kiri
	elif current_dir == "left_walk":
		anim.flip_h = true
		if not is_on_floor():
			anim.play("jump")
		elif moving:
			if anim.animation != "run":
				anim.play("run")
		else:
			if anim.animation != "idle_noSword":
				anim.play("idle_noSword")
	move_and_slide()
