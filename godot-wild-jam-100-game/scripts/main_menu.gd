extends MainMenu

@onready var start_button: Button = %StartButton
@onready var settings_button: Button = %SettingsButton
@onready var end_button: Button = %EndButton

@export var start_scene_path: String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalController.level_index=0
	GlobalController.popularity_points=50
	start_button.pressed.connect(_on_start_button_pressed)
	settings_button.pressed.connect(_on_settings_button_pressed)
	end_button.pressed.connect(_on_end_button_pressed)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _on_start_button_pressed():
	SceneLoader.load_scene(start_scene_path)
	
func _on_settings_button_pressed():
	_open_sub_menu(options_packed_scene)

func _on_end_button_pressed():
	get_tree().quit()
	
