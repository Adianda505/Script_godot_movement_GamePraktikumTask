extends CharacterBody2D

@onready var animated_sprite = $AnimatedSprite2D
@onready var deal_damage_zone = $DealDamageZone

const speed = 300
const jump_power = -350.0

var attack_type_: String
var current_attack: bool
var weapon_equip: bool

var gravity = 900


func _ready():
	Global.playerBody = self
	current_attack = false
	weapon_equip= true
	print("weapon:", weapon_equip)
	animated_sprite.animation_finished.connect(_on_animation_finished)
func _process(delta):

	if not is_on_floor():
		velocity.y += gravity * delta
		
	if Input.is_action_pressed("jump") and is_on_floor():
		velocity.y = jump_power
		
	var direction= Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
	
	if weapon_equip and !current_attack:
		if Input.is_action_just_pressed("left_mouse"):
			current_attack = true
			attack_type_ = "single" if is_on_floor() else "air"
	elif Input.is_action_just_pressed("right_mouse"):  
			current_attack = true
			attack_type_ = "double" if is_on_floor() else "air"


	elif Input.is_action_just_pressed("right_mouse"):
		current_attack = true
		if is_on_floor():
			attack_type_ = "double"
		else:
			attack_type_ = "air"
			
	handle_attack_animation(attack_type_)
	move_and_slide()
	handle_movement_animation(direction)
	
func handle_movement_animation(dir):
	if current_attack:
		return
	if !weapon_equip:
		if is_on_floor():
			if !velocity:
				animated_sprite.play("idle_noSword")
			if velocity:
				animated_sprite.play("run")
				toggle_flip_sprite(dir)
		elif !is_on_floor():
				animated_sprite.play("jump")
	if weapon_equip:
		if is_on_floor() and !current_attack:
			if !velocity:
				animated_sprite.play("idle_Sword")
			if velocity:
				animated_sprite.play("run")
				toggle_flip_sprite(dir)
		elif !is_on_floor() and !current_attack:
				animated_sprite.play("jump")
				
func toggle_flip_sprite(dir):
	if dir == 1:
		animated_sprite.flip_h = false
	if dir == -1:
		animated_sprite.flip_h = true
		
		
func handle_attack_animation(attack_type_):
	if weapon_equip:
		if current_attack:
			var animation = str(attack_type_, "_attack")
			print("PLAY:", animation)
			animated_sprite.play(animation)


func _on_animation_finished():
	if "attack" in animated_sprite.animation:
		current_attack = false
		attack_type_ = ""
