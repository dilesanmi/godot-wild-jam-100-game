# Implements the [blank][/blank] tag for the RichTextLabel node.
#
# This tag has no text content. It has one argument denoted with "?", where you must
# provide accepted values for this blank. Multiple values can be given, separated
# with ";".
# The tag accepts drag'n'drop payloads to assign values. The tag is clickable with
# the right mouse button to clear assigned values.
# The content of the tag must be a texture resource that represents the background for
# the assigned clue. Example:
#   [blank ?=detective;point-and-click][img]res://gui/theme/blanks/blue_blank_texture.tres[/img][/blank]
class_name BlankEffect extends RichTextEffect

signal blank_found(from_index: int, to_index: int, value: String, position: Vector2)

var bbcode: String = "blank"
var parsing_blanks: bool = true:
	set = set_parsing_blanks

var _current_blank_index: int = -1
var _current_blank_end: int = -1
var _current_blank_value: String = ""
var _current_blank_position: Vector2 = Vector2(-1.0, -1.0)

func _process_custom_fx(char_data: CharFXTransform) -> bool:
	# Do data parsing while drawing and updating effects, if this flag is enabled.
	if parsing_blanks:
		_process_blank(char_data)
	
	# This custom tag doesn't actually apply any effects on the text and is expected
	# to be empty anyway
	return true

func _process_blank(char_data: CharFXTransform) -> void:
	# The outline flag is set only for shadow and outline passes, but not the color pass.
	# We use this fact to make sure the processing is only done once per line.
	if not parsing_blanks || char_data.outline:
		return
	
	if char_data.relative_index == 0 && not _current_blank_index == -1:
		_notify_blank_found()
	
	if char_data.relative_index == 0:
		_current_blank_index = char_data.range.x
		_current_blank_value = char_data.env["?"]
		_current_blank_position = char_data.transform.origin
	
	_current_blank_end = char_data.range.y


func _notify_blank_found() -> void:
	print("BLANK HAS BEEN FOUND")
	blank_found.emit(_current_blank_index, _current_blank_end, _current_blank_value, _current_blank_position)
	
	_current_blank_index = -1
	_current_blank_end = -1
	_current_blank_value = ""
	_current_blank_position = Vector2(-1.0, -1.0)


func set_parsing_blanks(value: bool) -> void:
	if parsing_blanks == value:
		return
	
	parsing_blanks = value
	
	if parsing_blanks:
		_current_blank_index = -1
		_current_blank_end = -1
		_current_blank_value = ""
		_current_blank_position = Vector2(-1.0, -1.0)
	
	# Make sure we notify about the final blank.
	if not parsing_blanks && not _current_blank_index == -1:
		_notify_blank_found()

func get_parsing_blanks():
	return parsing_blanks
