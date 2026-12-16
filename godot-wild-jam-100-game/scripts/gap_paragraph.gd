@tool
class_name GapParagraph extends RichTextLabel

@onready var speech_manager: Node2D = %SpeechManager

const BLANK_TEXTURE := preload("res://style/blank_box_texture.tres")
const PENALTY:=3

var _blanks: Array[WordBlank] = []

var _blanks_index_map: Dictionary = {}
var _blanks_parsed: bool = false
var _blanks_text_buffer: TextLine = TextLine.new()

func _ready() -> void:
	#Connect blank found effect to method that renders these blanks in text
	var blank_effect: BlankEffect = custom_effects[0]
	blank_effect.blank_found.connect(_handle_new_blank)
	speech_manager.speech_declared.connect(_verify_results)
	speech_manager.sentence_started.connect(_prepare_blanks)


func _draw() -> void:
	# This must be done while drawing, see the note in _prepare_blanks() below.
	_process_blanks()
	
	# Draw text buffers for blanks with assigned values.
	var blank_color := get_theme_color("default_color")
	
	for blank_data in _blanks:
		if blank_data.text_buffer:
			var label_position := blank_data.rect.position
			label_position += (blank_data.rect.size - blank_data.text_buffer.get_size()) / 2.0
			
			blank_data.text_buffer.draw(get_canvas_item(), label_position, blank_color)
			

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		var mb := event as InputEventMouseButton
		
		# Handle right clicks on blank areas to clear the assigned value.
		if mb.pressed && mb.button_index == MOUSE_BUTTON_RIGHT:
			for blank_data in _blanks:
				if blank_data.rect.has_point(mb.position):
					_handle_blank_clicked(blank_data)
					break


func _handle_new_blank(from_index: int, to_index: int, blank_text: String, at_position: Vector2) -> void:
	# The RichTextLabel node doesn't expose a way to access its underlying text buffers. We
	# use our own buffer that takes the string value and font properties, and gives us a good
	# estimate for the size of the rendered text.
	_blanks_text_buffer.clear()
	_blanks_text_buffer.add_string(blank_text, get_theme_font("normal_font"), get_theme_font_size("normal_font_size"))
	
	var blank_rect := Rect2()
	blank_rect.size = BLANK_TEXTURE.get_size()
	blank_rect.position = at_position
	blank_rect.position.y -= (_blanks_text_buffer.get_line_ascent() - _blanks_text_buffer.get_line_descent() + blank_rect.size.y) / 2.0
	
	var blank_data := WordBlank.new()
	#blank_data.allowed_text = blank_text.split(";", false)
	#blank_data.rect = blank_rect
	#blank_data.span = Vector2i(from_index, to_index)
	
	for answer in blank_text.split(";", false):
		var parts = answer.split(":", false)

		if parts.size() == 2:
			var word := parts[0].strip_edges()
			var points := int(parts[1])
			
			print("SUCESSFULLY PARTED ANSWER")
			blank_data.allowed_text.append(word)
			blank_data.answer_points[word] = points
	
	blank_data.rect = blank_rect
	blank_data.span = Vector2i(from_index, to_index)
	
	# Only updating data now, blanks already registered.
	if _blanks_parsed:
		_blanks_index_map[blank_data.span].rect = blank_data.rect
		return
	
	_blanks.push_back(blank_data)
	_blanks_index_map[blank_data.span] = blank_data
	prints("new blank", blank_data)
	

func _can_drop_data(at_position: Vector2, data: Variant) -> bool:
	# Find out if we're hovering over one of the blanks.
	if data is not WordBank.WordBankDragData:
		print("WRONG DATA TYPE")
		return false
	
	for blank_data in _blanks:
		print("Blank rect: ", blank_data.rect)
		print("Mouse position: ", at_position)

		if blank_data.rect.has_point(at_position):
			print("VALID BLANK FOUND")
			return true
	print("NO BLANK FOUND")
	
	return false


func _drop_data(at_position: Vector2, data: Variant) -> void:
	# This method is the same as _can_drop_data(), but it actually accepts the data.
	# You can cache the results in _can_drop_data() to process this slightly faster.
	
	if data is not WordBank.WordBankDragData:
		print("NOPEE")
		return
	
	for blank_data in _blanks:
		if blank_data.rect.has_point(at_position):
			var text_value := (data as WordBank.WordBankDragData).value
			_handle_blank_assigned(blank_data, text_value)
			break


# Blank management.

func _prepare_blanks(update_only: bool) -> void:
	if not update_only:
		_blanks.clear()
		_blanks_index_map.clear()
		_blanks_parsed = false
	
	# We want to hijack the effect processing to extract some data for gameplay
	# purposes. We have to account for the fact that the effect is being processed
	# constantly, and that each line of the RichTextLabel node is processed 3
	# times (shadow, outline, color passes) per frame.
	#
	# To work within these limitations we manually enable parsing for just one
	# frame. We don't expect this data to change dynamically, so that's sufficient.
	
	var blank_effect: BlankEffect = custom_effects[0]
	blank_effect.parsing_blanks = true


func _process_blanks() -> void:
	# Finish the processing initiated by _prepare_blanks().
	
	var blank_effect: BlankEffect = custom_effects[0]
	
	if blank_effect.parsing_blanks:
		blank_effect.parsing_blanks = false
		_blanks_parsed = true


#Assign the word placed into the blank
func _handle_blank_assigned(blank_data: WordBlank, text_value: String) -> void:
	
	blank_data.set_assigned_text(text_value, get_theme_font("normal_font"),
	get_theme_font_size("normal_font_size"))
	prints("assigned", blank_data)

#Remove word from the blank
func _handle_blank_clicked(blank_data: WordBlank) -> void:
	blank_data.set_assigned_text("", get_theme_font("normal_font"),
		get_theme_font_size("normal_font_size"))
	prints("clicked", blank_data)

func _verify_results() -> void:
	print ("VERIFYING RESULTS")
	
	GlobalController.popularity_points+=get_score()
	print ("SCORE OF ",get_score())
	print ("POPULARITY IS ",GlobalController.popularity_points)

func get_score() -> int:
	var score:= 0
	
	for blank_data in _blanks:
		if blank_data.is_assigned_valid():
			score+=blank_data.get_score()
		else:
			score-=PENALTY
			
	score*=10
	return score


func get_max_score() -> int:
	var max_score := 0

	for blank_data in _blanks:
		var highest_points := 0

		for points in blank_data.answer_points.values():
			highest_points = maxi(highest_points, int(points))

		max_score += highest_points*10
		

	return max_score

class WordBlank:
	var rect: Rect2 = Rect2()
	var _assigned_text: String = ""
	
	var allowed_text: PackedStringArray = []
	var answer_points: Dictionary = {}

	var span: Vector2i = Vector2i(-1, -1)
	
	var text_buffer: TextLine = TextLine.new()
	
	func _to_string() -> String:
		return "(%s) %s <- %s" % [ rect, allowed_text, _assigned_text ]
	
	func is_assigned_valid() -> bool:
		return _assigned_text in allowed_text
	
	func get_score()->int:
		return answer_points.get(_assigned_text)

	func set_assigned_text(value: String, font:Font, font_size: int) -> void:
		if _assigned_text == value:
			return
		
		_assigned_text = value
		text_buffer.clear()
		text_buffer.add_string(_assigned_text, font, font_size)
		
