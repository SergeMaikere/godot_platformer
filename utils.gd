extends Node


class_name Utils

static func pipe ( funcs: Array[Callable] ):
	return func(arg: Variant): return funcs.reduce(func(g, f): return f.call(g), arg)
