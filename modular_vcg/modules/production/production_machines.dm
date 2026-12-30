
// machine to HEAT
/obj/machinery/power/manufacturing/smelter/industrial
	name = "industrial smelter"
	desc = "Industrial machine with the big heating elements. Even looking at that, you are feeling the heat... and some gasoline smell..."

	brand = "borisstroyprom"

// /obj/machinery/power/manufacturing/smelter/industrial/Initialize()
// 	. = ..()
// 	if(brand) // DARKPACK module - COMPANY_LOGOS - If we don't have a brand, disregard.
// 		AddElement(/datum/element/corp_label, GLOB.all_brandnames[brand])

/obj/machinery/power/manufacturing/smelter/industrial/Initialize()
	. = ..()

	var/brand_stuff = /datum/brand/boris_stroyprom

	AddElement(/datum/element/corp_label, brand_stuff)

/obj/machinery/power/manufacturing/smelter/industrial/update_overlays()
	. = ..()
	. += generate_io_overlays(dir, COLOR_RED_LIGHT) // OUT - stuff in it
	. += generate_io_overlays(REVERSE_DIR(dir), COLOR_VIBRANT_LIME) // IN - to crush
