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
	sprite.scale *= 2
	var solidCapsule : CapsuleShape2D = collisionShape.shape as CapsuleShape2D
	if(solidCapsule != null):
		solidCapsule.radius *= 2
		solidCapsule.height *= 2
	var hurtBoxColi: CollisionShape2D = hurtBox.get_node("CollisionShape2D")
	if(hurtBoxColi != null):
		var hurtBoxShape: RectangleShape2D = hurtBoxColi.shape
		if(hurtBoxShape != null):
			hurtBoxShape.size *= 2
	var pickColi: CollisionShape2D = pickupArea.get_node("CollisionShape2D")
	if(pickColi != null):
		var pickShape: RectangleShape2D = pickColi.shape
		if(pickShape != null):
			pickShape.size *= 2
	sizeDif = (sprite.texture.get_height() * sprite.scale.y) - oldSize
	#entity.global_position.y -= sizeDif/2
