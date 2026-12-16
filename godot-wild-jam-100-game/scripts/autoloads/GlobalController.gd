extends Node

signal popularity_changed(value: int)

var level_number: int
var popularity_points: int
var available_words: PackedStringArray = PackedStringArray()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	popularity_points=50 #THE AMOUNT OF POPULARITY YOU START WITH
	register_word("increase")
	register_word("decrease")
	register_word("taxes")
	register_word("food")
	register_word("poor")
	register_word("king")
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
	
func register_word(word: String) -> void:
	if not available_words.has(word):
		available_words.append(word)


func unregister_word(word: String) -> void:
	available_words.erase(word)
