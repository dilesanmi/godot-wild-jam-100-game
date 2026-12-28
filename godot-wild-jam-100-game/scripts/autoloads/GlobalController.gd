extends Node

signal popularity_changed(value: int)


var walk_tutorial:=false
var podium_tutorial:=false
var first_time_word_learnt:=true;
var speech_tutorial_played:=false
var popularity_tutorial_played:=false;

var level_index: int
var popularity_points: int
var available_words: PackedStringArray = PackedStringArray()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	popularity_points=50 #THE AMOUNT OF POPULARITY YOU START WITH
	register_word("increase")
	register_word("decrease")
	#register_word("taxes")
	#register_word("food")
	register_word("money")
	register_word("poor")
	register_word("silly")


func play_speech_tutorial():
	if(speech_tutorial_played):
		return
	
	await get_tree().process_frame
	
	if Dialogic.current_timeline != null:
		return
	Dialogic.start("tutorial_speech")
	speech_tutorial_played=true


func play_popularity_tutorial():
	if(popularity_tutorial_played):
		return
	
	await get_tree().process_frame
	
	if Dialogic.current_timeline != null:
		return
	Dialogic.start("tutorial_speech2")
	popularity_tutorial_played=true


func register_word(word: String) -> void:
	if not available_words.has(word):
		available_words.append(word)


func get_new_word(word: String) -> void:
	print("new world get?")
	if not available_words.has(word):
		print("new world get!")
		available_words.append(word)
		Dialogic.start("single_new_word_get")
		if(first_time_word_learnt):
			Dialogic.start("first_time_word")
			first_time_word_learnt=false


func register_word_list(words: PackedStringArray) -> void:
	for word in words:
		register_word(word)
		Dialogic.start("new_words_get")


func unregister_word(word: String) -> void:
	available_words.erase(word)
