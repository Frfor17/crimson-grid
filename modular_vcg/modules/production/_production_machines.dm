
// machine to HEAT
/obj/machinery/power/manufacturing/industrial

	name = "strange machine"
	desc = "You never saw it around... maybe tell someone?"
	brand = "borisstroyprom"

/obj/machinery/power/manufacturing/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(istype(tool, /obj/item/gas_can))
		var/obj/item/gas_can/G = tool
		playsound(loc, 'modular_darkpack/master_files/sounds/effects/gas_fill.ogg', 50, TRUE)
		to_chat(user, span_notice("You filled [src] with [tool]."))
		say("Gas filled.")
		G.stored_gasoline = 0
		is_operational = TRUE
		return ITEM_INTERACT_SUCCESS
	return NONE
