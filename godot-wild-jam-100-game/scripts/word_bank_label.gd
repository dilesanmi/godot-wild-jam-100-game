extends Label

var clue_text: String = ""

func _get_drag_data(_at_position: Vector2) -> Variant:
	print("DRAG STARTED: ", text)

	var preview := Label.new()
	preview.text = text
	set_drag_preview(preview)

	return text
