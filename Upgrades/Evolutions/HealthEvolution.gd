class_name HealthEvolution
extends BaseUpgrade

func AddComponent(entity: Node2D) -> void:
	pass

func ApplyUpgradeStats(entity: Node2D) -> void:
	var oldSize: float
	var sizeDif: float
	var statsComp: StatsComponent
	var healthComp: HealthComponent
	var sprite: Sprite2D
	var collisionShape : CollisionShape2D
	var hurtBox: HurtboxComponent
	var pickupArea: Area2D
	for child:Node in entity.get_children():
		if is_instance_of(child, StatsComponent):
			statsComp = child
		if is_instance_of(child, HealthComponent):
			healthComp = child
		if is_instance_of(child, Sprite2D):
			sprite = child
		if is_instance_of(child, CollisionShape2D):
			collisionShape = child
		if is_instance_of(child, HurtboxComponent):
			hurtBox = child
		if is_instance_of(child, Area2D) and child.name == "PickUpArea":
			pickupArea = child
	statsComp.SetMaxHealth(statsComp.maxHealth * 2)
	healthComp.SetUp(statsComp.maxHealth, true)
	
	oldSize = sprite.texture.get_height() * sprite.scale.y
	# scale everything from player 2x
	sprite.scale *= 2
	collisionShape.scale *= 2
	hurtBox.scale *= 2
	pickupArea.scale *= 2
	# move player half his size off the ground
	sizeDif = (sprite.texture.get_height() * sprite.scale.y) - oldSize
	entity.global_position.y -= sizeDif/2
