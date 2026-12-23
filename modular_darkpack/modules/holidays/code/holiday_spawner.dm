/obj/effect/spawner/holiday_spawner
	name = "holiday spawner"
	icon = 'modular_darkpack/modules/holidays/icons/landmarks.dmi'
	icon_state = "spawner"

/obj/effect/spawner/holiday_spawner
	var/spawn_chance = 100
	/// Assoc list of holiday defines/names to the type we spawn. Order is important for overlaping holidays.
	var/spawn_types
	///If set and no holiday object is spawned, spawn this instead.
	var/non_holiday_spawn


/obj/effect/spawner/holiday_spawner/Initialize(mapload)
	. = ..()
	if(!prob(spawn_chance))
		return .

	var/atom/spawned_object
	for(var/key, value in spawn_types)
		if(check_holidays(key))
			spawned_object = new value(get_turf(src))
			break

	if(!spawned_object)
		new non_holiday_spawn(get_turf(src))

	if(spawned_object)
		spawned_object.pixel_x = pixel_x
		spawned_object.pixel_y = pixel_y
		spawned_object.dir = dir

/obj/effect/spawner/holiday_spawner/porch
	spawn_chance = 90
	spawn_types = list(SPOOKY_SEASON = /obj/item/clothing/head/utility/hardhat/pumpkinhead)

// Block off some spaces for faires and christmas trees.
/obj/effect/spawner/holiday_spawner/christmas_roadblock
	icon_state = "roadblock"
	spawn_types = list(FESTIVE_SEASON = /obj/structure/roadblock)
