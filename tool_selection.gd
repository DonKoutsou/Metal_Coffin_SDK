extends Control

class_name ToolSelection

@export_file("*.tscn") var toolScenes : Array[String] = []
@export var ToolParent : Control
@export var ButtonParrent : Control
enum Tool {
	CARD_BUILDER,
	PALETTE_CREATOR,
}

var currentTool : Node
var currentToolIndex : int = -1

func _ready() -> void:
	ToolParent.visible = false
	for g in ButtonParrent.get_child_count():
		var child : Button = ButtonParrent.get_child(g)
		child.pressed.connect(_tool_button_pressed.bind(g))

func _tool_button_pressed(index : int) -> void:
	if (index == currentToolIndex):
		return
	
	if (currentTool):
		currentTool.queue_free()
	currentToolIndex = index
	
	var newTool : PackedScene = load(toolScenes[currentToolIndex])
	currentTool = newTool.instantiate()
	ToolParent.add_child(currentTool)
	ToolParent.visible = true


func _on_close_tool_pressed() -> void:
	ToolParent.visible = false
	currentToolIndex = -1
	currentTool.queue_free()
