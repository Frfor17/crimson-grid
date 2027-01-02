// machine TO SMELT
/obj/machinery/power/manufacturing/smelter/industrial
	name = "industrial smelter"
	desc = "Branded Industrial machine with the big heating elements. Even looking at that, you are feeling the heat... and some gasoline smell..."

	// icon = 'modular_vcg/modules/production/icons/industrial_machines.dmi'
	// icon_state = "smelter_endrone"

	brand = "endrone"

/obj/machinery/power/manufacturing/industrial/smelter/industrial/update_overlays()
	. = ..()
	. += generate_io_overlays(dir, COLOR_SECURITY_RED) // OUT - stuff in it
	. += generate_io_overlays(REVERSE_DIR(dir), COLOR_VIBRANT_LIME) // IN - to crush
