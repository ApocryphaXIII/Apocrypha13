#if defined(UNIT_TESTS) || defined(SPACEMAN_DMM)
/datum/unit_test/shadowlands_caul

/datum/unit_test/shadowlands_caul/Run()
	var/turf/caul_turf = run_loc_floor_bottom_left
	var/mob/living/carbon/human/consistent/user = allocate(/mob/living/carbon/human/consistent, caul_turf)
	var/obj/item/knife/knife = allocate(/obj/item/knife, caul_turf)
	var/obj/structure/meateor_fluff/flesh_pod/shadowlands/caul = allocate(/obj/structure/meateor_fluff/flesh_pod/shadowlands, caul_turf)
	caul.item_interaction(user, knife, list())

	if(!(locate(/mob/living/basic/ghost/swarm/shadowlands) in caul_turf))
		Fail("Cutting open a Shadowlands caul did not spawn a wraith.", __FILE__, __LINE__)
	if(locate(/obj/item/organ) in caul_turf)
		Fail("Cutting open a Shadowlands caul spawned an organ.", __FILE__, __LINE__)

	var/turf/normal_turf = get_step(caul_turf, EAST)
	var/obj/structure/meateor_fluff/flesh_pod/normal_caul = allocate(/obj/structure/meateor_fluff/flesh_pod, normal_turf)
	normal_caul.take_damage(normal_caul.max_integrity)
	if(!(locate(/obj/item/organ) in normal_turf))
		Fail("Destroying a normal flesh pod did not spawn an organ.", __FILE__, __LINE__)

/datum/unit_test/shadowlands_sarcophagus_layer

/datum/unit_test/shadowlands_sarcophagus_layer/Run()
	var/obj/sarcophagus/shadowlands/sarcophagus = allocate(/obj/sarcophagus/shadowlands)
	var/obj/item/claymore/longsword/keeper/sword = allocate(/obj/item/claymore/longsword/keeper)
	if(sarcophagus.plane != sword.plane || sarcophagus.layer >= sword.layer)
		Fail("The Brother's Keeper does not render above the Shadowlands sarcophagus.", __FILE__, __LINE__)
#endif
