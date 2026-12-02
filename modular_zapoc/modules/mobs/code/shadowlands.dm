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

/mob/living/simple_animal/hostile/megafauna/wendigo/noportal/onceborn
	name = "abyss-tainted onceborn"
	desc = "A spectre of incredible age that has succumbed to a darkness beyond Creation and Oblivion."
	loot = list(/obj/structure/closet/crate/necropolis/tendril)
	guaranteed_butcher_results = list(/obj/item/organ/cyberimp/arm/toolkit/shard/katana = 1, /obj/item/wendigo_skull/onceborn = 1)
