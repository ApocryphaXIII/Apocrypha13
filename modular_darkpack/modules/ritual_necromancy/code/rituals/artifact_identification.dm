/obj/ritual_rune/necromancy/identification
	name = "occult items identification"
	desc = "Identifies a single occult item"
	icon_state = "rune4"
	word = "WUTZ'DIS"
	cost = 1

/obj/ritual_rune/necromancy/identification/complete()
	. = ..()
	for(var/obj/item/occult_artifact/VA in loc)
		var/mob/living/carbon/human/identifier = usr
		if(VA.identified)
			to_chat(identifier, span_warning("You have already identified this artifact."))
			return
		VA.identify()
		qdel(src)
		return
