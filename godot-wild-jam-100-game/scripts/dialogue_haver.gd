extends Area2D

@export var timeline_id: String
var interactable:=false
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


func _process(_delta: float) -> void:
	if(interactable && Input.is_action_just_pressed("interact") && Dialogic.current_timeline == null):
		Dialogic.start(timeline_id)


func _on_body_entered(body: Node2D) -> void:
	if(body.name=="Player"):
		print("dialogue ready")
		interactable=true


func _on_body_exited(body: Node2D) -> void:
	if(body.name=="Player"):
		print("dialogue unready")
		interactable=false
