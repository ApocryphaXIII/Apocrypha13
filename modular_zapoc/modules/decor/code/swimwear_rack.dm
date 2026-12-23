/obj/structure/dresser/swimwear_rack
	name = "swimwear rack"
	desc = "A clothing rack full of swimwear and regular underwear for changing."
	icon = 'modular_darkpack/modules/decor/icons/rack.dmi'
	icon_state = "rack2"

/obj/structure/dresser/swimwear_rack/Initialize(mapload)
	. = ..()
	icon_state = "rack[rand(1, 5)]"
