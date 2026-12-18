extends Control

@onready var popularity_label: Label = $Panel/VBoxContainer/PopularityLabel
@onready var continue_button: Button = $Panel/VBoxContainer/ContinueButton
@onready var speech_manager: SpeechManager = %SpeechManager

func ready() -> void:
	visible=false


func show_results(previous_popularity: int) -> void:
	visible = true
	popularity_label.text = "Popularity points: %d -> %d" % [previous_popularity, 
	GlobalController.popularity_points]


func _on_continue_button_pressed() -> void:
	print("PRESS")
	if(GlobalController.level_index==3):
		print("oh the games over")
		SceneLoader.load_scene("uid://bah3k6tqey1cy")
	else:
		var level_path = "res://scenes/levels/castle_town_%s.tscn" % GlobalController.level_index
		SceneLoader.load_scene(level_path)
	
	
	
