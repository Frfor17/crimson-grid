// machine TO CRUSH
/obj/machinery/power/manufacturing/crusher/industrial
	name = "industrial crusher"
	desc = "You never saw it around... maybe tell someone?"
	icon = 'modular_vcg/modules/production/icons/industrial_machines.dmi'
	icon_state = "crusher_boris"
	brand = "borisstroyprom"

/obj/machinery/power/manufacturing/crusher/industrial/update_overlays()
	. = ..()
	. += generate_io_overlays(dir, COLOR_SYNDIE_RED_HEAD) // OUT - stuff in it
	. += generate_io_overlays(REVERSE_DIR(dir), COLOR_VIBRANT_LIME) // IN - to crush
