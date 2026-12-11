extends CharacterBody2D


@export var jump_velocity: int = 400
@export var gravity: int = 600
var SPEED: int = 300
signal shoot ( position: Vector2, directtion: Vector2 )
var direction_x: float = 0.0


func get_direction_x () -> float: 
	return Input.get_axis("left", "right")
	
func set_direction_x (d: float) -> float:
	direction_x = d
	return d

func move (d: float) -> Vector2:
	var v = velocity
	v.x = d * SPEED
	return v

func player_jump (v: Vector2) -> Vector2:
	if not Input.is_action_just_pressed('jump') or not is_on_floor(): return v
	print('Kriss Kross')
	v.y = -jump_velocity
	return v
	
func apply_gravity (delta: float, v: Vector2) -> Vector2:
	v.y += gravity * delta
	return v
	
func process_velocity ( delta: float ) -> Vector2:
	return Utils.pipe( 
		[ 
			set_direction_x,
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
	
func get_animation ():
	if not is_on_floor(): return 'jump'
	if direction_x == 0: return 'idle'
	return 'run'
	
func animate ():
	$PlayerSprites.flip_h = direction_x < 0
	$AnimationPlayer.current_animation = get_animation()

func _physics_process(delta: float) -> void:
	animate()
	move_player(delta)
	player_shoot($ReloadTime)
