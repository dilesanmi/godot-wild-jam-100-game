class_name WordBank extends HFlowContainer

const ENTRY_SCENE := preload("res://scenes/word_bank_label.tscn")

var _words: PackedStringArray = PackedStringArray()

func _ready() -> void:

	for word in GlobalController.available_words:
		_add_available_word(word)

func _add_available_word(text: String) -> void:
	if _words.has(text):
		return
	
	var label := ENTRY_SCENE.instantiate()
	label.text = text
	add_child(label)
	
	label.set_drag_forwarding(
		_get_clue_drag_data.bind(text),
		Callable(),
		Callable()
	)
	
	_words.push_back(text)
	
func use_word(text: String) -> void:
	_words.erase(text)

	for child in get_children():
		if child is Label and child.text == text:
			child.queue_free()
			break


func return_word(text: String) -> void:
	_add_available_word(text)


func _get_clue_drag_data(_at_position:Vector2, text: String) -> Variant:
	var data := WordBankDragData.new()
	data.value = text
	
	var preview := ENTRY_SCENE.instantiate()
	preview.text = text
	
	#preview.position = Vector2(-preview.size.x / 2, -preview.size.y / 2)

	set_drag_preview(preview)
	
	return data


class WordBankDragData:
	var value: String = ""
