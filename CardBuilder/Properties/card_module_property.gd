extends PanelContainer

class_name CardModuleProperty

@export var nameLabel : Label
@export var removeButton : Button
@export var resetButton : Button


@warning_ignore("unused_signal")
signal PropertyChanged(pName : String, newValue : Variant)
signal RemoveRequest(value : Variant)
signal ResetRequest

var propertyName : String
var propertyValue : Variant

func SetMax(_newMax : Variant) -> void:
	pass

func ToggleReset(t : bool) -> void:
	resetButton.visible = t

func SetProperty(pName : String, value : Variant) -> void:
	propertyName = pName
	propertyValue = value
	nameLabel.text = CardHelper.prettify_class_name(pName)

func SetRemovable(t : bool) -> void:
	removeButton.visible = t


func _on_remove_pressed() -> void:
	RemoveRequest.emit(propertyValue)

func _on_reset_pressed() -> void:
	ResetRequest.emit()
