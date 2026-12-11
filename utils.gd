extends Node


class_name Utils

static func pipe ( funcs: Array[Callable] ):
	return func(arg: Variant): return funcs.reduce(func(g, f): return f.call(g), arg)

static func add_position ( node: Node2D, position: Vector2, offset: Vector2 = Vector2.ZERO):
	node.position = position + offset
	return node
	
static func add_direction ( node: Node2D, direction: Vector2 ):
	node.direction = direction
	return node
	
	
static func add_a_child ( parent: Node2D, child: Node2D ):
	parent.add_child(child)
	return child
	
static func voyeur (x: Variant):
	print('\n*********VOYEUR*********')
	print(x)
	print('************************\n')
	return x
