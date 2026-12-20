class_name SpeechManager extends Node2D

signal popularity_changed
signal speech_declared
signal sentence_started(update_only:bool)

@export var levels: Array[SpeechLevel] = []
@export var gap_paragraph: GapParagraph
@export var declare_button: Button
@export var results_screen: Control


var current_level: SpeechLevel
var sentence_index:= 0
var starting_popularity:int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	declare_button.pressed.connect(_on_declare_button_pressed)
	Dialogic.timeline_ended.connect(_on_dialogue_finished)
	starting_popularity= GlobalController.popularity_points
	load_level()
	load_sentence()



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func load_level() -> void:
	current_level= levels[GlobalController.level_index]
	GlobalController.play_speech_tutorial()


func load_sentence() -> void:
	if(GlobalController.popularity_points<=0):
		SceneLoader.load_scene("uid://dtut8kchy4f6w")
		
	if sentence_index>current_level.sentences.size()-1:
		print("ALL SENTENCES ARE DONESIES")
		_on_level_ended()
	else:
		print("SENTENCE LOADED")
		gap_paragraph.text=current_level.sentences[sentence_index].sentence_text


func _on_level_ended():
	#Show the popularity you have then end level
	GlobalController.level_index+=1
	
	results_screen.show_results(starting_popularity)


func _on_declare_button_pressed():
	speech_declared.emit()
	sentence_index+=1

	var timeline: String
	var percentage= (float(gap_paragraph.get_score())/
	float(gap_paragraph.get_max_score()))*100.0
	
	print(gap_paragraph.get_score())
	print(gap_paragraph.get_max_score())
	print("PERCENTAGE:",percentage)
	
	if(percentage==100):
		timeline="perfect_score"
	elif(percentage>50):
		timeline="high_score"
	elif(percentage>=0):
		GlobalController.popularity_points-=30 #Temp spaghetti code balance modifier
		timeline="low_score"
	else:
		timeline="bad_score"
	
	#if(current_level.sentences[sentence_index].special_words)
	Dialogic.start(timeline)


func _on_dialogue_finished():
	GlobalController.play_speech_tutorial()
	GlobalController.play_popularity_tutorial()
	
	GlobalController.popularity_changed.emit(GlobalController.popularity_points)
	sentence_started.emit(false)
	load_sentence()
