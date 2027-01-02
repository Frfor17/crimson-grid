// industrial machine for production
/obj/machinery/power/manufacturing/lathe/industrial
	name = "industrial assembling machine"
	desc = "You can see some kinda of complex processing unit... Near the control panel you can see the engraved insturction: Lathes the set recipe until it runs out of resources. Only accepts sheets or other kinds of material stacks."
	brand = "borisstroyprom"


/obj/machinery/power/manufacturing/lathe/industrial/Initialize(mapload)
	. = ..()
	stored_research = GLOB.autounlock_techwebs[/datum/techweb/autounlocking/autolathe]
	stored_research.add_design_by_id("vamp_door_wood")

/obj/machinery/power/manufacturing/lathe/industrial/update_overlays()
	. = ..()
	. += generate_io_overlays(dir, COLOR_SYNDIE_RED_HEAD) // OUT - stuff in it
	. += generate_io_overlays(REVERSE_DIR(dir), COLOR_VIBRANT_LIME) // IN - to crush
