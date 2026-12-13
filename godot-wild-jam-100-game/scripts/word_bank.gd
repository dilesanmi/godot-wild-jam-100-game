class_name WordBank extends HFlowContainer

const ENTRY_SCENE := preload("res://scenes/word_bank_label.tscn")

var _words: PackedStringArray = PackedStringArray()

func _ready() -> void:
	_add_word("pizza")


#Adding word to the word bank
func _add_word(text: String) -> void:
	if _words.has(text):
		return
	
	var label := ENTRY_SCENE.instantiate()
	label.text = text
	add_child(label)
	print("WORD ADDED")
	
	label.set_drag_forwarding(
		_get_word_drag_data.bind(text),
		Callable(),
		Callable()
	)
	
	_words.push_back(text)
	
func _get_word_drag_data(_at_position:Vector2, text: String) -> Variant:
	var data := WordBankDragData.new()
	data.value = text
	
	var preview := ENTRY_SCENE.instantiate()
	preview.text = text
	set_drag_preview(preview)
	
	return data


class WordBankDragData:
	var value: String = ""
