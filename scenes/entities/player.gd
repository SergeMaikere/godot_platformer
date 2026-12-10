extends CharacterBody2D


@export var jump_velocity: int = 400
@export var gravity: int = 600
var SPEED: int = 300
signal shoot ( position: Vector2, directtion: Vector2 )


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
	return delta
	
func player_shoot (timer: Timer):
	if not timer.is_stopped() or not Input.is_action_just_pressed('shoot'): return
	timer.start()
	shoot.emit(position, get_local_mouse_position().normalized())
	return timer

func _physics_process(delta: float) -> void:
	move_player(delta)
	player_shoot($ReloadTime)
