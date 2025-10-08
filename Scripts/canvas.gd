extends Control
@onready var canvas: Control = $"."
@onready var reset_timer: Timer = $"../../ResetTimer"
@onready var line_edit: LineEdit = $"../LineEdit"

var List = [] 
const offsetX = 145
const offsetY = 180

func _on_view_scene_points(Hmmm: Array) -> void:
	ResetScene()
	line_edit.editable = false
	List = Hmmm
	var Origin = Vector2(0.0,0.0)
	var end1

	var n = 0;
	while n < len(List): 
		end1 = List[n]
		var line = Line2D.new()
		line.add_point(Origin)
		line.add_point(end1)
		line.scale = Vector2(8,8)
		line.width = 0.1
		line.position = canvas.get_screen_position() + Vector2(offsetX, offsetY)
		add_child(line)
		await get_tree().create_timer(0.01).timeout
		n+=1

	var Spiral = Line2D.new()
	for k in List:
		Spiral.add_point(k)
	Spiral.scale = Vector2(8,8)
	Spiral.default_color = Color.RED
	Spiral.width = 0.1
	Spiral.position = canvas.get_screen_position() + Vector2(offsetX, offsetY)
	add_child(Spiral)
	
	reset_timer.start()

func ResetScene():
	for child in get_children():
		child.queue_free()
	line_edit.editable = true

func _on_timer_timeout() -> void:
	reset_timer.stop()
	ResetScene()
