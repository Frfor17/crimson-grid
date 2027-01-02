/obj/machinery/power/manufacturing/unloader/industrial
	name = "industrial unloader machine"
	desc = "Big machine with many small manipulators... And the ramp for holding something... You can read ingraved instruction near exit of the machine: Unloads crates (and ore boxes) passed into it, ejecting the empty crate to the side and its contents forwards. Use a multitool to flip the crate output."
	brand = "borisstroyprom"

/obj/machinery/power/manufacturing/unloader/industrial/update_overlays()
	. = ..()
	. += generate_io_overlays(dir, COLOR_SYNDIE_RED_HEAD) // OUT - stuff in it
	. += generate_io_overlays(REVERSE_DIR(dir), COLOR_VIBRANT_LIME) // IN - crate
	. += generate_io_overlays(turn(dir, flip_side ? 90 : -90), COLOR_SYNDIE_RED_HEAD) // OUT -- empty crate
