extends LineEdit

signal PANIC

func _on_text_submitted(new_text: String) -> void:
	var iterations = clampi(int(new_text), 5, 10000)
	PANIC.emit(iterations)
	clear()
