extends CharacterBody2D


var SPEED: int = 300
@export var jump_velocity: int = 400
@export var gravity: int = 600


func get_direction_x () -> float: 
	return Input.get_axis("left", "right")

func move (d: float):
	var v = velocity
	v.x = d * SPEED
	return v

func player_jump (v: Vector2):
	if not Input.is_action_just_pressed('jump') or not is_on_floor(): return v
	print('Kriss Kross')
	v.y = -jump_velocity
	return v
	
func apply_gravity (delta: float, v: Vector2):
	v.y += gravity * delta
	return v
	
func process_velocity ( delta: float ):
	return Utils.pipe( 
		[ 
			move, 
			player_jump, 
			func(v): return apply_gravity(delta, v) 
		] 
	).call(get_direction_x())

func move_player (delta: float):
	velocity = process_velocity(delta)
	move_and_slide()
	

func _physics_process(delta: float) -> void:
	move_player(delta)
