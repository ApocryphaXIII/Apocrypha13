#if defined(UNIT_TESTS) || defined(SPACEMAN_DMM)
/datum/unit_test/shadowlands_onceborn_mapload

/datum/unit_test/shadowlands_onceborn_mapload/Run()
	var/turf/spawn_turf = run_loc_floor_bottom_left
	SSatoms.map_loader_begin("onceborn unit test")
	var/obj/effect/spawner/onceborn/spawner = new(spawn_turf)
	SSatoms.map_loader_stop("onceborn unit test")
	SSatoms.InitializeAtoms(list(spawner))
	var/mob/living/simple_animal/hostile/megafauna/wendigo/noportal/onceborn = locate() in spawn_turf
	if(!onceborn || !(onceborn.flags_1 & INITIALIZED_1))
		Fail("The mapped Onceborn spawner did not create an initialized wendigo.", __FILE__, __LINE__)
		return
	if(onceborn.starting != spawn_turf || onceborn.name != "abyss-tainted onceborn" || onceborn.real_name != onceborn.name)
		Fail("The mapped Onceborn was not initialized at its spawn location with the correct name.", __FILE__, __LINE__)

/datum/unit_test/shadowlands_onceborn

/datum/unit_test/shadowlands_onceborn/Run()
	var/turf/spawn_turf = run_loc_floor_bottom_left
	new /obj/effect/spawner/onceborn(spawn_turf)
	var/mob/living/simple_animal/hostile/megafauna/wendigo/noportal/onceborn = locate() in spawn_turf
	if(!onceborn)
		Fail("The Onceborn spawner did not spawn a wendigo.", __FILE__, __LINE__)
		return
	if(onceborn.name != "abyss-tainted onceborn" || onceborn.real_name != onceborn.name)
		Fail("The Onceborn has the wrong name.", __FILE__, __LINE__)

	var/turf/normal_turf = get_step(spawn_turf, EAST)
	var/mob/living/simple_animal/hostile/megafauna/wendigo/noportal/normal_wendigo = allocate(/mob/living/simple_animal/hostile/megafauna/wendigo/noportal, normal_turf)
	if(normal_wendigo.name != "wendigo" || !normal_wendigo.guaranteed_butcher_results[/obj/item/wendigo_blood] || !normal_wendigo.guaranteed_butcher_results[/obj/item/wendigo_skull])
		Fail("The normal wendigo's name or butcher drops were changed.", __FILE__, __LINE__)

	if(length(onceborn.loot) != 1 || onceborn.loot[1] != /obj/structure/closet/crate/necropolis/tendril)
		Fail("The Onceborn has the wrong death loot.", __FILE__, __LINE__)
	if(length(onceborn.guaranteed_butcher_results) != 2 || onceborn.guaranteed_butcher_results[/obj/item/wendigo_skull/onceborn] != 1 || onceborn.guaranteed_butcher_results[/obj/item/organ/cyberimp/arm/toolkit/shard/katana] != 1)
		Fail("The Onceborn has the wrong butcher drops.", __FILE__, __LINE__)
	onceborn.drop_loot(spawn_turf)
	if(!(locate(/obj/structure/closet/crate/necropolis/tendril) in spawn_turf))
		Fail("The Onceborn did not drop its chest.", __FILE__, __LINE__)
#endif
