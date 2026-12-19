extends Node2D

var walk_tutorial:=false
var podium_tutorial:=false

@onready var tutorial_trigger_1: Area2D = $"../BARRIERS/TutorialTrigger1"
@onready var tutorial_trigger_2: Area2D = $"../BARRIERS/TutorialTrigger2"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	tutorial_trigger_1.body_entered.connect(_on_tutorial_trigger_1_body_entered)
	tutorial_trigger_2.body_entered.connect(_on_tutorial_trigger_2_body_entered)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
#Tutorial would be doing:
#Walk around learn to interact
#Tell them to talk to NPCs
#Make a speech at the podium


func _on_tutorial_trigger_1_body_entered(body: Node2D) -> void:
	
	if(body.name=="Player" && !walk_tutorial):
		print("walk tutorial")
		Dialogic.start("tutorial_walk")
		walk_tutorial=true
		



func _on_tutorial_trigger_2_body_entered(body: Node2D) -> void:
	
	if(body.name=="Player" && !podium_tutorial):
		print("podium tutorial")
		Dialogic.start("tutorial_podium")
		podium_tutorial=true
		
