extends CharacterBody2D

@export var gravity = 700
@export var walk_speed = 500
@export var jump_speed = -400
@export var double_time = 200
@export var dash_time = 0.2

@onready var animated_sprite_2d = $AnimatedSprite2D
@onready var stand_col = $CollisionStand

var allow_jump = true
var last_pressed_left = 0
var last_pressed_right = 0
var current_speed = 1
var is_dashing = false
var dash_timer = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animated_sprite_2d.play("default")
	pass # Replace with function body.

# Function to keep the animation assignment.
func animate() -> void:
	
	if is_dashing:
		animated_sprite_2d.play("dash")
		
	elif velocity.y < 0:
		animated_sprite_2d.play("jump")
		
	elif velocity.y > 0:
		animated_sprite_2d.play("fall")

	elif Input.is_action_pressed("ui_down"):
		animated_sprite_2d.play("crouch")
		
	elif abs(velocity.x) > 500:
		animated_sprite_2d.play("dash")

	elif velocity.x != 0:
		animated_sprite_2d.play("walk")

	else:
		animated_sprite_2d.play("default")

# Function for dashing
func start_dash(direction):
	is_dashing = true
	dash_timer = dash_time
	velocity.x = direction * walk_speed * 4

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	velocity.y += delta * gravity
	
	if is_dashing:
		dash_timer -= delta
		if dash_timer <= 0:
			is_dashing = false
		
	if is_on_floor():
		allow_jump = true
	
	if Input.is_action_pressed("ui_down"):
		current_speed = 0.5
		allow_jump = false
		stand_col.disabled = true
	else:
		current_speed = 1
		stand_col.disabled = false
		
		if is_on_floor() and Input.is_action_just_pressed("ui_up"):
			velocity.y = jump_speed
		
		if !is_on_floor() and Input.is_action_just_pressed("ui_up") and allow_jump:
			velocity.y = jump_speed
			allow_jump = false
	
	if Input.is_action_pressed("ui_left"):
		velocity.x = -walk_speed * current_speed
		if Input.is_action_just_pressed("ui_left") and Time.get_ticks_msec() - last_pressed_left < double_time:
			start_dash(-1)
		last_pressed_left = Time.get_ticks_msec()
		animated_sprite_2d.flip_h = true

	elif Input.is_action_pressed("ui_right"):
		velocity.x = walk_speed * current_speed
		if Input.is_action_just_pressed("ui_right") and Time.get_ticks_msec() - last_pressed_right < double_time:
			start_dash(1)
		last_pressed_right = Time.get_ticks_msec()
		animated_sprite_2d.flip_h = false
		
	else:
		velocity.x = 0
		
	move_and_slide()
	animate()
