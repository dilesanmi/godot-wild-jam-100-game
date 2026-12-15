extends MainMenu

@onready var start_button: Button = %StartButton
@export var start_scene_path: String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_button.pressed.connect(_on_start_button_pressed)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _on_start_button_pressed():
	SceneLoader.load_scene(start_scene_path)
