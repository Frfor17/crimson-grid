// machine TO CRUSH
/obj/machinery/power/manufacturing/industrial/crusher/industrial
	name = "industrial crusher"

/obj/machinery/power/manufacturing/smelter/industrial/update_overlays()
	. = ..()
	. += generate_io_overlays(dir, COLOR_RED_LIGHT) // OUT - stuff in it
	. += generate_io_overlays(REVERSE_DIR(dir), COLOR_VIBRANT_LIME) // IN - to crush
