
// machine to HEAT
/obj/machinery/power/manufacturing

	name = "strange machine"
	desc = "You never saw it around... maybe tell someone?"
	brand = "borisstroyprom"

	// do industrial machine filled with the gas?
	var/gas_filled = FALSE

/obj/machinery/power/manufacturing/examine(mob/user)
	. = ..()
	if(gas_filled)
		. += span_green("You can see a RED LIGHT near Fuel Symbol looks <b>[capitalize("GREEN")]</b>")
	. += span_danger("You can see a RED LIGHT near Fuel Symbol looks <b>[capitalize("RED")]</b>")

/obj/machinery/power/manufacturing/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(istype(tool, /obj/item/gas_can))
		var/obj/item/gas_can/G = tool
		playsound(loc, 'modular_darkpack/master_files/sounds/effects/gas_fill.ogg', 50, TRUE)
		to_chat(user, span_notice("You filled [src] with [tool]."))
		say("Gas filled.")
		G.stored_gasoline = 0
		gas_filled = TRUE
		is_operational = TRUE
		return ITEM_INTERACT_SUCCESS
	return NONE
