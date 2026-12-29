/mob/living/basic/ghost/swarm/shadowlands
	name = "wraith"
	desc = "One of the many citizens of the Shadowlands. They seem pretty wary of you."

/mob/living/basic/lasombra/better/hostile/shadowlands
	name = "shadowy spectre"
	desc = "A wraith that has given in to its destructive desires and become a spectre. Strangely filled with darkness..."
	maxHealth = 100
	health = 100
	melee_damage_lower = 25
	melee_damage_upper = 25

/obj/effect/spawner/onceborn
	name = "abyss-tainted onceborn"
	icon = 'icons/mob/simple/icemoon/64x64megafauna.dmi'
	icon_state = "wendigo"
	pixel_x = -16

/obj/effect/spawner/onceborn/Initialize(mapload)
	. = ..()
	var/mob/living/simple_animal/hostile/megafauna/wendigo/noportal/onceborn = new(loc)
	onceborn.name = name
	onceborn.real_name = name
	onceborn.desc = "A spectre of incredible age that has succumbed to a darkness beyond Creation and Oblivion."
	onceborn.loot = list(/obj/structure/closet/crate/necropolis/tendril)
	onceborn.guaranteed_butcher_results = list(/obj/item/organ/cyberimp/arm/toolkit/shard/katana = 1, /obj/item/wendigo_skull/onceborn = 1)
