/// Creates a magazine for all ammo subtypes of a caliber family.
// mag_id         : Non-string id of the magazine, used for the path of the final object
// cal_id         : Non-string id of the caliber family, such as: tenmm
// str_name       : Player visible string name of ammo type, such as: "10mm"
// icon_dmi       : Dmi file where the iconstate exists, such as: 'icons/obj/ammo.dmi'
// state          : Icon_state string of magazine used by this magazine, such as: "10mm-extended"
// has_count_icons: If TRUE, the magazine has multiple icon_states depending on how full it is.
// mag_size       : Number of bullets capable of being stored in the magazine
// extended_size  : Number of bullets capable of being stored in the extended version of the magazine
// drum_size  	  : Number of bullets capable of being stored in the drum version of the magazine
#define CREATE_MAGAZINE_VARIANTS(mag_id, cal_id, str_name, icon_dmi, state, has_count_icons, mag_size) \
/obj/item/ammo_magazine/mag_ ##mag_id { \
	name = "magazine (" + str_name + ")"; \
	desc = "A " + str_name + " magazine, it can fit " + #mag_size + " rounds."; \
	icon = icon_dmi; \
	icon_state = state; \
	mag_type = MAGAZINE; \
	caliber = #cal_id; \
	matter = list(MAT_STEEL = PER_BULLET_MATERIAL_COST * mag_size); \
	ammo_type = /obj/item/ammo_casing/case_ ##cal_id; \
	max_ammo = mag_size; \
	multiple_sprites = has_count_icons; \
}; \
/obj/item/ammo_magazine/mag_ ##mag_id/empty { \
	initial_ammo = 0; \
}; \
/obj/item/ammo_magazine/mag_ ##mag_id/practice { \
	name = "magazine (" + str_name + " practice)"; \
	matter = list(MAT_STEEL = PER_BULLET_MATERIAL_COST * mag_size); \
	ammo_type = /obj/item/ammo_casing/case_ ##cal_id/practice; \
}; \
/obj/item/ammo_magazine/mag_ ##mag_id/rubber { \
	name = "magazine (" + str_name + " rubber)"; \
	matter = list(MAT_STEEL = PER_BULLET_MATERIAL_COST * mag_size); \
	ammo_type = /obj/item/ammo_casing/case_ ##cal_id/rubber; \
}; \
/obj/item/ammo_magazine/mag_ ##mag_id/ap { \
	name = "magazine (" + str_name + " armor-piercing)"; \
	matter = list(MAT_STEEL = PER_BULLET_MATERIAL_COST * mag_size); \
	ammo_type = /obj/item/ammo_casing/case_ ##cal_id/ap; \
}; \
/obj/item/ammo_magazine/mag_ ##mag_id/hp { \
	name = "magazine (" + str_name + " hollow-point)"; \
	matter = list(MAT_STEEL = PER_BULLET_MATERIAL_COST * mag_size); \
	ammo_type = /obj/item/ammo_casing/case_ ##cal_id/hp; \
}; \
/obj/item/ammo_magazine/mag_ ##mag_id/emp { \
	name = "magazine (" + str_name + " haywire)"; \
	matter = list(MAT_STEEL = PER_BULLET_MATERIAL_COST * mag_size, MAT_URANIUM = PER_BULLET_MATERIAL_COST * mag_size); \
	ammo_type = /obj/item/ammo_casing/case_ ##cal_id/emp; \
};

// Optional extended mag
#define CREATE_MAGAZINE_EXTENDED(mag_id, str_name, icon_dmi, state, has_count_icons, mag_size) \
/obj/item/ammo_magazine/mag_ ##mag_id/extended { \
	name = "magazine (" + str_name + " extended)"; \
	icon = icon_dmi; \
	icon_state = state; \
	multiple_sprites = has_count_icons; \
	max_ammo = mag_size; \
};

// Optional drum mag
#define CREATE_MAGAZINE_DRUM(mag_id, str_name, icon_dmi, state, has_count_icons, mag_size) \
/obj/item/ammo_magazine/mag_ ##mag_id/drum { \
	name = "drum (" + str_name + ")"; \
	icon = icon_dmi; \
	icon_state = state; \
	multiple_sprites = has_count_icons; \
	max_ammo = mag_size; \
};

// Ammo boxes
#define CREATE_AMMOBOX_VARIANTS(cal_id, str_name, icon_dmi, state, has_count_icons, mag_size) \
/obj/item/ammo_magazine/ammo_box/box_ ##cal_id { \
	name = "ammo box (" + str_name + ")"; \
	desc = "A box of " + #mag_size + " " + str_name + " rounds"; \
	icon = icon_dmi; \
	icon_state = state; \
	caliber = #cal_id; \
	multiple_sprites = has_count_icons; \
	max_ammo = mag_size; \
	ammo_type = /obj/item/ammo_casing/case_ ##cal_id; \
	matter = list(MAT_STEEL = PER_BULLET_MATERIAL_COST * mag_size); \
}; \
/obj/item/ammo_magazine/ammo_box/box_ ##cal_id/rubber { \
	name = "ammo box (" + str_name + " rubber )"; \
	desc = "A box of " + #mag_size + " " + str_name + " rubber rounds"; \
	ammo_type = /obj/item/ammo_casing/case_ ##cal_id/rubber; \
}; \
/obj/item/ammo_magazine/ammo_box/box_ ##cal_id/hp { \
	name = "ammo box (" + str_name + " hollow-point )"; \
	desc = "A box of " + #mag_size + " " + str_name + " hollow-point rounds"; \
	ammo_type = /obj/item/ammo_casing/case_ ##cal_id/hp; \
}; \
/obj/item/ammo_magazine/ammo_box/box_ ##cal_id/ap { \
	name = "ammo box (" + str_name + " armor-piercing )"; \
	desc = "A box of " + #mag_size + " " + str_name + " armor-piercing rounds"; \
	ammo_type = /obj/item/ammo_casing/case_ ##cal_id/ap; \
}; \
/obj/item/ammo_magazine/ammo_box/box_ ##cal_id/emp { \
	name = "ammo box (" + str_name + " haywire )"; \
	desc = "A box of " + #mag_size + " " + str_name + " haywire rounds"; \
	ammo_type = /obj/item/ammo_casing/case_ ##cal_id/emp; \
};

/////////////////////////////////////////////////////////////////////////////////////////
// 9mm
/////////////////////////////////////////////////////////////////////////////////////////

// standard_ninemm guns
CREATE_MAGAZINE_VARIANTS(standard_ninemm, ninemm, "9mm", 'modular_alpha_gattening/icons/obj/magazines.dmi', "pistol_light", TRUE, 17)
CREATE_MAGAZINE_EXTENDED(standard_ninemm, "9mm", 'icons/obj/ammo.dmi', "9mm", TRUE, 30)
CREATE_MAGAZINE_DRUM(standard_ninemm, "9mm", 'icons/obj/ammo.dmi', "ashot-mag", TRUE, 50)
// Ammo box
CREATE_AMMOBOX_VARIANTS(tenmm, "9mm", 'icons/obj/ammo.dmi', "boxhrifle", TRUE, 51)

/////////////////////////////////////////////////////////////////////////////////////////
// 10mm
/////////////////////////////////////////////////////////////////////////////////////////

// testtenmil guns
CREATE_MAGAZINE_VARIANTS(testtenmil, tenmm, "10mm", 'icons/obj/ammo.dmi', "10mm", TRUE, 20)
CREATE_MAGAZINE_EXTENDED(testtenmil, "10mm", 'icons/obj/ammo.dmi', "10mm", TRUE, 30)
CREATE_MAGAZINE_DRUM(testtenmil, "10mm", 'icons/obj/ammo.dmi', "ashot-mag", TRUE, 50)
// Ammo box
CREATE_AMMOBOX_VARIANTS(tenmm, "10mm", 'icons/obj/ammo.dmi', "boxhrifle", TRUE, 50)

/////////////////////////////////////////////////////////////////////////////////////////
// 11mm
/////////////////////////////////////////////////////////////////////////////////////////

// heavy pistols SDF, NT
CREATE_MAGAZINE_VARIANTS(standard_elevenmm, elevenmm, "11x40mm", 'modular_alpha_gattening/icons/obj/magazines.dmi', "pistol_heavy", TRUE, 10)
// Ammo box
CREATE_AMMOBOX_VARIANTS(elevenmm, "11x40mm", 'icons/obj/ammo.dmi', "boxhrifle", TRUE, 30)

/////////////////////////////////////////////////////////////////////////////////////////
// 4.6mm
/////////////////////////////////////////////////////////////////////////////////////////

// civilian pistols
CREATE_MAGAZINE_VARIANTS(civ_pequeno, pequeno, "4.6x22mm", 'modular_alpha_gattening/icons/obj/magazines.dmi', "pistol_holdout", TRUE, 8)
CREATE_MAGAZINE_EXTENDED(civ_pequeno, "4.6x22mm", 'modular_alpha_gattening/icons/obj/magazines.dmi', "smg_light", TRUE, 32)
// Ammo box
CREATE_AMMOBOX_VARIANTS(pequeno, "4.6x22mm", 'icons/obj/ammo.dmi', "boxhrifle", TRUE, 64)

/////////////////////////////////////////////////////////////////////////////////////////
// 12mm - 12.7x50mm
/////////////////////////////////////////////////////////////////////////////////////////

// scarborough heavy pistol
CREATE_MAGAZINE_VARIANTS(scar_shortfifty, shortfifty, "12.7x50mm", 'modular_alpha_gattening/icons/obj/magazines.dmi', "pistol_heavy", TRUE, 12)
// Ammo box
CREATE_AMMOBOX_VARIANTS(pequeno, "4.6x22mm", 'icons/obj/ammo.dmi', "boxhrifle", TRUE, 48)

/////////////////////////////////////////////////////////////////////////////////////////
// 10mm caseless - 10x20mm caseless
/////////////////////////////////////////////////////////////////////////////////////////

// terran arms pistol
CREATE_MAGAZINE_VARIANTS(tgmc_tenmm, tencaseless, "10x20mm caseless", 'modular_alpha_gattening/icons/obj/magazines.dmi', "pistol_light", TRUE, 20)
// Ammo box
CREATE_AMMOBOX_VARIANTS(tencaseless, "10x20mm caseless", 'icons/obj/ammo.dmi', "boxhrifle", TRUE, 60)

/////////////////////////////////////////////////////////////////////////////////////////
// 11mm caseless - 11x23mm caseless
/////////////////////////////////////////////////////////////////////////////////////////

// terran arms heavy pistol
CREATE_MAGAZINE_VARIANTS(tgmc_elevenmm, elevencaseless, "11x23mm caseless", 'modular_alpha_gattening/icons/obj/magazines.dmi', "pistol_medium", TRUE, 14)
// Ammo box
CREATE_AMMOBOX_VARIANTS(elevencaseless, "11x23mm caseless", 'icons/obj/ammo.dmi', "boxhrifle", TRUE, 42)

/////////////////////////////////////////////////////////////////////////////////////////
// 15mm caseless - 15x40mm caseless
/////////////////////////////////////////////////////////////////////////////////////////

// R76 Xeno Magnum unique
CREATE_MAGAZINE_VARIANTS(tgmc_xenomag, xenomag, "15x40mmR caseless", 'modular_alpha_gattening/icons/obj/magazines.dmi', "rev", TRUE, 6)
// Ammo box
CREATE_AMMOBOX_VARIANTS(xenomag, "15x40mmR caseless", 'icons/obj/ammo.dmi', "boxhrifle", TRUE, 18)

/////////////////////////////////////////////////////////////////////////////////////////
// 9mm slavic - 9x26mm
/////////////////////////////////////////////////////////////////////////////////////////

// panslav pistols
CREATE_MAGAZINE_VARIANTS(panslav_ninemm, nineblyat, "9x26mm", 'modular_alpha_gattening/icons/obj/magazines.dmi', "pistol_medium", TRUE, 13)
// Ammo box
CREATE_AMMOBOX_VARIANTS(panslav_ninemm, "9x26mm", 'icons/obj/ammo.dmi', "boxhrifle", TRUE, 39)

/////////////////////////////////////////////////////////////////////////////////////////
// 6mm rifle - 6x48mm
/////////////////////////////////////////////////////////////////////////////////////////

// standard intermediate rifle cartridge
CREATE_MAGAZINE_VARIANTS(standard_sixmm, sixmm, "6x48mm", 'modular_alpha_gattening/icons/obj/magazines.dmi', "rifle_light", TRUE, 21)
CREATE_MAGAZINE_EXTENDED(standard_sixmm, "6x48mm", 'modular_alpha_gattening/icons/obj/magazines.dmi', "rifle_light_large", TRUE, 41)
// Ammo box
CREATE_AMMOBOX_VARIANTS(standard_sixmm, "6x48mm", 'icons/obj/ammo.dmi', "boxhrifle", TRUE, 84)

/////////////////////////////////////////////////////////////////////////////////////////
// 9mm rifle - 9x74mm
/////////////////////////////////////////////////////////////////////////////////////////

// standard full power rifle cartridge
CREATE_MAGAZINE_VARIANTS(standard_ninerifle, ninerifle, "9x74mm", 'modular_alpha_gattening/icons/obj/magazines.dmi', "rifle_medium", TRUE, 15)
CREATE_MAGAZINE_EXTENDED(standard_ninerifle, "9x74mm", 'modular_alpha_gattening/icons/obj/magazines.dmi', "rifle_medium_large", TRUE, 30)
// Ammo box
CREATE_AMMOBOX_VARIANTS(standard_ninerifle, "9x74mm", 'icons/obj/ammo.dmi', "boxhrifle", TRUE, 60)

/////////////////////////////////////////////////////////////////////////////////////////
// 5mm caseless - 5x40mm caseless
/////////////////////////////////////////////////////////////////////////////////////////

// hos rifle unique
CREATE_MAGAZINE_VARIANTS(hos_fivemm, fivemm, "5x40mm", 'modular_alpha_gattening/icons/obj/magazines.dmi', "rifle_caseless", TRUE, 25)
// Ammo box
CREATE_AMMOBOX_VARIANTS(hos_fivemm, "5x40mm", 'icons/obj/ammo.dmi', "boxhrifle", TRUE, 50)

/////////////////////////////////////////////////////////////////////////////////////////
// 5.5mm - 5.5x41mm
/////////////////////////////////////////////////////////////////////////////////////////

// standard scarborough intermediate rifle cartridge
CREATE_MAGAZINE_VARIANTS(scar_fivemm, fivemm, "5.5x41mm", 'modular_alpha_gattening/icons/obj/magazines.dmi', "rifle_light_alt", TRUE, 40)
// Ammo box
CREATE_AMMOBOX_VARIANTS(scar_fivemm, "5.5x41mm", 'icons/obj/ammo.dmi', "boxhrifle", TRUE, 80)

/////////////////////////////////////////////////////////////////////////////////////////
// 8.6mm - 8.6x63mm
/////////////////////////////////////////////////////////////////////////////////////////

// standard scarborough full power rifle cartridge
CREATE_MAGAZINE_VARIANTS(scar_eightmm, eightbysix, "8.6x63mm", 'modular_alpha_gattening/icons/obj/magazines.dmi', "rifle_c35x", TRUE, 25)
// Ammo box
CREATE_AMMOBOX_VARIANTS(scar_eightmm, "8.6x63mm", 'icons/obj/ammo.dmi', "boxhrifle", TRUE, 50)

/////////////////////////////////////////////////////////////////////////////////////////
// 10mm caseless rifle - 10x45mm caseless
/////////////////////////////////////////////////////////////////////////////////////////

// standard terran arms full power rifle cartridge
CREATE_MAGAZINE_VARIANTS(tgmc_stdrifle, colmar, "10x45mm caseless", 'modular_alpha_gattening/icons/obj/magazines.dmi', "rifle_caseless_alt", TRUE, 40)
CREATE_MAGAZINE_EXTENDED(tgmc_stdrifle, "10x45mm caseless", 'modular_alpha_gattening/icons/obj/magazines.dmi', "rifle_caseless_alt_large", TRUE, 99)
// Ammo box
CREATE_AMMOBOX_VARIANTS(tgmc_stdrifle, "10x45mm caseless", 'icons/obj/ammo.dmi', "boxhrifle", TRUE, 80)

/////////////////////////////////////////////////////////////////////////////////////////
// 7.63mm - 7.63x40mm
/////////////////////////////////////////////////////////////////////////////////////////

// standard panslav rifle cartridge
CREATE_MAGAZINE_VARIANTS(panslav_stdrifle, blyat, "7.63x40mm", 'modular_alpha_gattening/icons/obj/magazines.dmi', "rifle_medium_alt", TRUE, 30)
CREATE_MAGAZINE_EXTENDED(panslav_stdrifle, "7.63x40mm", 'modular_alpha_gattening/icons/obj/magazines.dmi', "rifle_medium_alt", TRUE, 45)
CREATE_MAGAZINE_DRUM(panslav_stdrifle, "7.63x40mm", 'modular_alpha_gattening/icons/obj/magazines.dmi', "rifle_drum", TRUE, 71)
// Ammo box
CREATE_AMMOBOX_VARIANTS(tgmc_stdrifle, "7.63x40mm", 'icons/obj/ammo.dmi', "boxhrifle", TRUE, 60)

/////////////////////////////////////////////////////////////////////////////////////////
// 13mm - 13.5x50mm
/////////////////////////////////////////////////////////////////////////////////////////

// standard panslav full power rifle cartridge
CREATE_MAGAZINE_VARIANTS(panslav_stdrifle, bigblyat, "13.5x50mm", 'modular_alpha_gattening/icons/obj/magazines.dmi', "rifle_heavy_alt", TRUE, 20)
// Ammo box
CREATE_AMMOBOX_VARIANTS(tgmc_stdrifle, "7.63x40mm", 'icons/obj/ammo.dmi', "boxhrifle", TRUE, 40)

/////////////////////////////////////////////////////////////////////////////////////////
// 14.5mm - 14.5x120mm
/////////////////////////////////////////////////////////////////////////////////////////

// big hole puncher
CREATE_MAGAZINE_VARIANTS(standard_antimat, amr, "14.5x120mm", 'modular_alpha_gattening/icons/obj/magazines.dmi', "rifle_magnum", TRUE, 5)
// Ammo box
CREATE_AMMOBOX_VARIANTS(standard_antimat, "14.5x120mm", 'icons/obj/ammo.dmi', "boxhrifle", TRUE, 15)

/////////////////////////////////////////////////////////////////////////////////////////
// NEXT AMMO
/////////////////////////////////////////////////////////////////////////////////////////



#undef CREATE_MAGAZINE_VARIANTS
#undef CREATE_MAGAZINE_EXTENDED
#undef CREATE_AMMOBOX_VARIANTS
