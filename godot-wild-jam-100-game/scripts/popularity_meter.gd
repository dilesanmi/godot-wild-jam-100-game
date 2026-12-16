extends Control

@onready var speech_manager: SpeechManager = %SpeechManager
@onready var popularity_bar: ProgressBar = $PopularityBar

var popularity: int
var previous_popularity: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalController.popularity_changed.connect(set_popularity)
	previous_popularity=GlobalController.popularity_points
	popularity_bar.value=GlobalController.popularity_points


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func set_popularity(value:int) -> void:
	print("CHANGING POPULARITY")
	popularity=value
	var tween = create_tween()
	tween.tween_property(popularity_bar,"value",value,1).set_trans(Tween.TRANS_CUBIC).set_delay(0.1)
	
	previous_popularity=value
	
