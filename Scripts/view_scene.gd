extends Node2D

signal Points

var List = []

func _on_line_edit_panic(iterations: int) -> void:
	for n in iterations:
		var help = points(n)
		List.append(help) 
	Points.emit(List)
	List = []

func angle(x) -> float:
	var sum = 0;
	for n in x:
		sum += asin(1/sqrt(n+1))
	return sum

func points(x) -> Vector2:
	return (sqrt(x+1) * Vector2(cos(angle(x)), sin(angle(x))))
