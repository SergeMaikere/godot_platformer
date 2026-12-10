extends Node2D

const BULLET: PackedScene = preload("res://scenes/objects/bullet.tscn")


func create_bullet ( position: Vector2, direction: Vector2 ):
	return Utils.pipe(
		[	
			Utils.voyeur,
			func (node): return Utils.add_position(node, position, direction * 10),
			Utils.voyeur,
			func (node): return Utils.add_direction(node, direction),
			func (node): return Utils.add_a_child($Objects, node)
		]
	).call(BULLET.instantiate())

func _on_player_shoot(position: Vector2, direction: Vector2) -> void:
	create_bullet(position, direction)
