/obj/structure/meateor_fluff/flesh_pod/shadowlands
	name = "pulsating caul"

/obj/structure/meateor_fluff/flesh_pod/shadowlands/Initialize(mapload)
	. = ..()
	stored_organ = /mob/living/basic/ghost/swarm/shadowlands

/obj/structure/meateor_fluff/flesh_pod_open/shadowlands
	name = "ruptured caul"
	desc = "A pod of disturbing ectoplasmic meat, this one is now void of its prior occupant."

/obj/sarcophagus/shadowlands
	anchored = TRUE
	layer = TABLE_LAYER
	resistance_flags = INDESTRUCTIBLE | BOMB_PROOF
