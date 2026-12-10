/mob/living/basic/mining/legion_brood/infest(mob/living/carbon/human/target)
	qdel(src)

/obj/item/organ/legion_tumour/on_life(seconds_per_tick)
	stage = 0
	return ..()

/obj/item/organ/legion_tumour/infest()
	return

/obj/item/organ/legion_tumour/attack(mob/living/target, mob/living/user, list/modifiers, list/attack_modifiers)
	if (IS_UNCONSCIOUS(target) || (organ_flags & ORGAN_FAILING))
		balloon_alert(user, "cannot use tumour!")
		return
	return ..()

#ifdef UNIT_TESTS
/datum/unit_test/legion_infection

/datum/unit_test/legion_infection/Run()
	var/mob/living/carbon/human/patient = allocate(/mob/living/carbon/human/consistent)
	patient.Unconscious(10 SECONDS)
	if (!IS_UNCONSCIOUS(patient))
		return Fail("Patient was not unconscious")

	var/turf/patient_location = get_turf(patient)
	for (var/skull_type in list(/mob/living/basic/mining/legion_brood, /mob/living/basic/mining/legion_brood/snow, /mob/living/basic/mining/legion_brood/gray_masses))
		var/mob/living/basic/mining/legion_brood/skull = allocate(skull_type, patient_location)
		skull.melee_attack(patient)
		if (QDELETED(patient) || patient.stat == DEAD || patient.loc != patient_location)
			return Fail("[skull_type] converted an unconscious patient")

	var/mob/living/basic/mining/legion_brood/boss_skull = allocate(/mob/living/basic/mining/legion_brood, patient_location)
	boss_skull.infest(patient)
	if (QDELETED(patient) || patient.stat == DEAD || patient.loc != patient_location)
		return Fail("Legion boss infestation killed the patient")

	var/obj/item/organ/legion_tumour/tumour = allocate(/obj/item/organ/legion_tumour, patient_location)
	tumour.Insert(patient, special = TRUE)
	tumour.stage = 4
	tumour.elapsed_time = tumour.growth_time
	tumour.on_life(1)
	if (tumour.stage > 1)
		return Fail("Legion tumour reached a harmful stage")
	tumour.infest()
	if (QDELETED(patient) || patient.stat == DEAD || patient.loc != patient_location)
		return Fail("Legion tumour converted its host")

	tumour.Remove(patient, special = TRUE)
	tumour.attack(patient, patient)
	if (QDELETED(tumour) || QDELETED(patient) || patient.stat == DEAD || patient.loc != patient_location)
		return Fail("Legion tumour converted an unconscious patient when applied")
#endif
