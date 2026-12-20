/obj/structure/fluff/grate
	name = "large grate"
	desc = "Shiny. Is that a hairball?"
	icon = 'modular_zapoc/modules/decor/icons/grate.dmi'
	icon_state = "grate"

/obj/structure/fluff/grate/Initialize(mapload)
	. = ..()
	var/turf/open/grate_turf = loc
	if(!istype(grate_turf))
		return
	RegisterSignal(grate_turf, COMSIG_COMPONENT_ADDED, PROC_REF(on_turf_component_added))

/obj/structure/fluff/grate/proc/on_turf_component_added(turf/open/source, datum/component/added_component)
	SIGNAL_HANDLER
	if(istype(added_component, /datum/component/wet_floor))
		qdel(added_component)
// should basically remove wet floor components from the turf it's before they have a chance to do anything, so it's nonslip. might be a better way to do it, idk

/obj/structure/fluff/grate/rusty
	desc = "Rusty. Is that a hairball?"
	icon_state = "grate-rust"

/obj/structure/fluff/grate/round
	icon_state = "grate_round"

/obj/structure/fluff/grate/rusty/round
	icon_state = "grate_round-rust"

/obj/structure/fluff/grate/drain
	name = "drain"
	icon_state = "grate_small"

/obj/structure/fluff/grate/drain/rusty
	desc = "Rusty. Is that a hairball?"
	icon_state = "grate_small-rust"
