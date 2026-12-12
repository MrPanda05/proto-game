class_name FragmentationUpdate
extends BaseUpgrade

@export var FragmentationNode: PackedScene


func ApplyUpgradeStats(entity: Node2D) -> void:
	pass

func AddComponent(entity: Node2D) -> void:
	var frag: Node = entity.get_node_or_null("FragmentationComponent")
	if(frag == null):
		var instance:FragmentationComponent = FragmentationNode.instantiate()
		instance._myUpgrade = self
		entity.add_child(instance)
