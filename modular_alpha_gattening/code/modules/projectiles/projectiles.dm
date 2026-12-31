#define CREATE_PROJECTILE_BASE(id) /obj/item/projectile/bullet/proj_ ##id
#define CREATE_PROJECTILE_PRACTICE(id) /obj/item/projectile/bullet/proj_ ##id/practice
#define CREATE_PROJECTILE_RUBBER(id) /obj/item/projectile/bullet/proj_ ##id/rubber
#define CREATE_PROJECTILE_ARMORPIERCING(id) /obj/item/projectile/bullet/proj_ ##id/ap
#define CREATE_PROJECTILE_HOLLOWPOINT(id) /obj/item/projectile/bullet/proj_ ##id/hp

/////////////////////////////////////////////////////////////////////////////////////////
// 9mm - 9x19mm
/////////////////////////////////////////////////////////////////////////////////////////

CREATE_PROJECTILE_BASE(ninemm)
	damage = BULLET_DAMAGE_MODERATE
	BULLET_DEFINE_HUD("pistol")
	fire_sound = 'sound/weapons/gunshot2.ogg'
	BULLET_DEFINE_STANDARD_MATERIALS

CREATE_PROJECTILE_PRACTICE(ninemm)
	damage = BULLET_DAMAGE_LOW
	BULLET_DEFINE_HUD("smg_light")
	BULLET_DEFINE_BLUNT

CREATE_PROJECTILE_RUBBER(ninemm)
	armor_penetration = BULLET_PENETRATION_POOR
	damage = BULLET_DAMAGE_MILD
	agony = BULLET_DAMAGE_HIGH
	check_armour = "melee"
	BULLET_DEFINE_BLUNT

CREATE_PROJECTILE_ARMORPIERCING(ninemm)
	armor_penetration = BULLET_PENETRATION_GREAT
	BULLET_DEFINE_HUD("pistol_ap")

CREATE_PROJECTILE_HOLLOWPOINT(ninemm)
	armor_penetration = BULLET_PENETRATION_POOR
	BULLET_DEFINE_HUD("pistol_hollow")

/////////////////////////////////////////////////////////////////////////////////////////
// 10mm - 10x25mm
/////////////////////////////////////////////////////////////////////////////////////////

CREATE_PROJECTILE_BASE(tenmm)
	damage = BULLET_DAMAGE_MODERATE
	BULLET_DEFINE_HUD("pistol")
	fire_sound = 'sound/weapons/gunshot2.ogg'
	BULLET_DEFINE_STANDARD_MATERIALS

CREATE_PROJECTILE_PRACTICE(tenmm)
	damage = BULLET_DAMAGE_LOW
	BULLET_DEFINE_HUD("smg_light")
	BULLET_DEFINE_BLUNT

CREATE_PROJECTILE_RUBBER(tenmm)
	armor_penetration = BULLET_PENETRATION_POOR
	damage = BULLET_DAMAGE_MILD
	agony = BULLET_DAMAGE_HIGH
	check_armour = "melee"
	BULLET_DEFINE_BLUNT

CREATE_PROJECTILE_ARMORPIERCING(tenmm)
	armor_penetration = BULLET_PENETRATION_GREAT
	BULLET_DEFINE_HUD("pistol_ap")

CREATE_PROJECTILE_HOLLOWPOINT(tenmm)
	armor_penetration = BULLET_PENETRATION_POOR
	BULLET_DEFINE_HUD("pistol_hollow")

/////////////////////////////////////////////////////////////////////////////////////////
// 11mm - 11x40mm
/////////////////////////////////////////////////////////////////////////////////////////

CREATE_PROJECTILE_BASE(elevenmm)
	damage = BULLET_DAMAGE_HIGH
	BULLET_DEFINE_HUD("revolver")
	fire_sound = 'sound/weapons/gunshot2.ogg'
	BULLET_DEFINE_STANDARD_MATERIALS

CREATE_PROJECTILE_PRACTICE(elevenmm)
	damage = BULLET_DAMAGE_LOW
	BULLET_DEFINE_HUD("pistol_light")
	BULLET_DEFINE_BLUNT

CREATE_PROJECTILE_RUBBER(elevenmm)
	armor_penetration = BULLET_PENETRATION_POOR
	damage = BULLET_DAMAGE_MILD
	agony = BULLET_DAMAGE_VERYHIGH
	check_armour = "melee"
	BULLET_DEFINE_BLUNT

CREATE_PROJECTILE_ARMORPIERCING(elevenmm)
	armor_penetration = BULLET_PENETRATION_GREAT
	BULLET_DEFINE_HUD("revolver_heavy")

CREATE_PROJECTILE_HOLLOWPOINT(elevenmm)
	armor_penetration = BULLET_PENETRATION_POOR
	BULLET_DEFINE_HUD("revolver_small")

/////////////////////////////////////////////////////////////////////////////////////////
// 4.6mm - 4.6x22mm
/////////////////////////////////////////////////////////////////////////////////////////

CREATE_PROJECTILE_BASE(pequeno)
	damage = BULLET_DAMAGE_MODERATE
	BULLET_DEFINE_HUD("smg")
	fire_sound = 'sound/weapons/gunshot2.ogg'
	BULLET_DEFINE_STANDARD_MATERIALS

CREATE_PROJECTILE_PRACTICE(pequeno)
	damage = BULLET_DAMAGE_LOW
	BULLET_DEFINE_HUD("smg_light")
	BULLET_DEFINE_BLUNT

CREATE_PROJECTILE_RUBBER(pequeno)
	armor_penetration = BULLET_PENETRATION_POOR
	damage = BULLET_DAMAGE_MILD
	agony = BULLET_DAMAGE_HIGH
	check_armour = "melee"
	BULLET_DEFINE_BLUNT

CREATE_PROJECTILE_ARMORPIERCING(pequeno)
	armor_penetration = BULLET_PENETRATION_GREAT
	BULLET_DEFINE_HUD("smg_ap")

/////////////////////////////////////////////////////////////////////////////////////////
// 12mm - 12.7x50mm
/////////////////////////////////////////////////////////////////////////////////////////

CREATE_PROJECTILE_BASE(shortfifty)
	damage = BULLET_DAMAGE_MODERATE
	BULLET_DEFINE_HUD("revolver_heavy")
	fire_sound = 'sound/weapons/gunshot2.ogg'
	BULLET_DEFINE_STANDARD_MATERIALS

/////////////////////////////////////////////////////////////////////////////////////////
// 10mm caseless - 10x20mm caseless
/////////////////////////////////////////////////////////////////////////////////////////

CREATE_PROJECTILE_BASE(tencaseless)
	damage = BULLET_DAMAGE_MODERATE
	BULLET_DEFINE_HUD("pistol")
	fire_sound = 'sound/weapons/gunshot2.ogg'
	BULLET_DEFINE_STANDARD_MATERIALS

CREATE_PROJECTILE_RUBBER(tencaseless)
	armor_penetration = BULLET_PENETRATION_POOR
	damage = BULLET_DAMAGE_MILD
	agony = BULLET_DAMAGE_HIGH
	check_armour = "melee"
	BULLET_DEFINE_BLUNT

CREATE_PROJECTILE_ARMORPIERCING(tencaseless)
	armor_penetration = BULLET_PENETRATION_GREAT
	BULLET_DEFINE_HUD("pistol_ap")

CREATE_PROJECTILE_HOLLOWPOINT(tencaseless)
	armor_penetration = BULLET_PENETRATION_POOR
	BULLET_DEFINE_HUD("pistol_hollow")

/////////////////////////////////////////////////////////////////////////////////////////
// 11mm caseless - 11x23mm caseless
/////////////////////////////////////////////////////////////////////////////////////////

CREATE_PROJECTILE_BASE(elevencaseless)
	damage = BULLET_DAMAGE_MODERATE
	BULLET_DEFINE_HUD("pistol")
	fire_sound = 'sound/weapons/gunshot2.ogg'
	BULLET_DEFINE_STANDARD_MATERIALS

CREATE_PROJECTILE_RUBBER(elevencaseless)
	armor_penetration = BULLET_PENETRATION_POOR
	damage = BULLET_DAMAGE_MILD
	agony = BULLET_DAMAGE_HIGH
	check_armour = "melee"
	BULLET_DEFINE_BLUNT

CREATE_PROJECTILE_ARMORPIERCING(elevencaseless)
	armor_penetration = BULLET_PENETRATION_GREAT
	BULLET_DEFINE_HUD("pistol_ap")

CREATE_PROJECTILE_HOLLOWPOINT(elevencaseless)
	armor_penetration = BULLET_PENETRATION_POOR
	BULLET_DEFINE_HUD("pistol_hollow")

/////////////////////////////////////////////////////////////////////////////////////////
// 15mm caseless - 15x40mm caseless - R76 Xeno Magnum unique
/////////////////////////////////////////////////////////////////////////////////////////

CREATE_PROJECTILE_BASE(xenomag)
	damage = BULLET_DAMAGE_MODERATE
	BULLET_DEFINE_HUD("pistol_fire")
	fire_sound = 'sound/weapons/gunshot2.ogg'
	BULLET_DEFINE_STANDARD_MATERIALS

CREATE_PROJECTILE_ARMORPIERCING(xenomag)
	armor_penetration = BULLET_PENETRATION_GREAT
	BULLET_DEFINE_HUD("pistol_ap")

/////////////////////////////////////////////////////////////////////////////////////////
// 9mm slavic - 9x26mm
/////////////////////////////////////////////////////////////////////////////////////////

CREATE_PROJECTILE_BASE(nineblyat)
	damage = BULLET_DAMAGE_MODERATE
	BULLET_DEFINE_HUD("pistol")
	fire_sound = 'sound/weapons/gunshot2.ogg'
	BULLET_DEFINE_STANDARD_MATERIALS

CREATE_PROJECTILE_PRACTICE(nineblyat)
	damage = BULLET_DAMAGE_LOW
	BULLET_DEFINE_HUD("smg_light")
	BULLET_DEFINE_BLUNT

CREATE_PROJECTILE_RUBBER(nineblyat)
	armor_penetration = BULLET_PENETRATION_POOR
	damage = BULLET_DAMAGE_MILD
	agony = BULLET_DAMAGE_HIGH
	check_armour = "melee"
	BULLET_DEFINE_BLUNT

CREATE_PROJECTILE_ARMORPIERCING(nineblyat)
	armor_penetration = BULLET_PENETRATION_GREAT
	BULLET_DEFINE_HUD("pistol_ap")

CREATE_PROJECTILE_HOLLOWPOINT(nineblyat)
	armor_penetration = BULLET_PENETRATION_POOR
	BULLET_DEFINE_HUD("pistol_hollow")


/////////////////////////////////////////////////////////////////////////////////////////
// rifle calibers
/////////////////////////////////////////////////////////////////////////////////////////


/////////////////////////////////////////////////////////////////////////////////////////
// 6mm - 6x48mm
/////////////////////////////////////////////////////////////////////////////////////////

CREATE_PROJECTILE_BASE(sixmm)
	damage = BULLET_DAMAGE_MODERATE
	BULLET_DEFINE_HUD("pistol")
	fire_sound = 'sound/weapons/gunshot2.ogg'
	BULLET_DEFINE_STANDARD_MATERIALS

CREATE_PROJECTILE_PRACTICE(sixmm)
	damage = BULLET_DAMAGE_LOW
	BULLET_DEFINE_HUD("smg_light")
	BULLET_DEFINE_BLUNT

CREATE_PROJECTILE_RUBBER(sixmm)
	armor_penetration = BULLET_PENETRATION_POOR
	damage = BULLET_DAMAGE_MILD
	agony = BULLET_DAMAGE_HIGH
	check_armour = "melee"
	BULLET_DEFINE_BLUNT

CREATE_PROJECTILE_ARMORPIERCING(sixmm)
	armor_penetration = BULLET_PENETRATION_GREAT
	BULLET_DEFINE_HUD("pistol_ap")

CREATE_PROJECTILE_HOLLOWPOINT(sixmm)
	armor_penetration = BULLET_PENETRATION_POOR
	BULLET_DEFINE_HUD("pistol_hollow")

/////////////////////////////////////////////////////////////////////////////////////////
// 9mm rifle cal - 9x74mm
/////////////////////////////////////////////////////////////////////////////////////////

CREATE_PROJECTILE_BASE(ninerifle)
	damage = BULLET_DAMAGE_MODERATE
	BULLET_DEFINE_HUD("pistol")
	fire_sound = 'sound/weapons/gunshot2.ogg'
	BULLET_DEFINE_STANDARD_MATERIALS

CREATE_PROJECTILE_PRACTICE(ninerifle)
	damage = BULLET_DAMAGE_LOW
	BULLET_DEFINE_HUD("smg_light")
	BULLET_DEFINE_BLUNT

CREATE_PROJECTILE_RUBBER(ninerifle)
	armor_penetration = BULLET_PENETRATION_POOR
	damage = BULLET_DAMAGE_MILD
	agony = BULLET_DAMAGE_HIGH
	check_armour = "melee"
	BULLET_DEFINE_BLUNT

CREATE_PROJECTILE_ARMORPIERCING(ninerifle)
	armor_penetration = BULLET_PENETRATION_GREAT
	BULLET_DEFINE_HUD("pistol_ap")

CREATE_PROJECTILE_HOLLOWPOINT(ninerifle)
	armor_penetration = BULLET_PENETRATION_POOR
	BULLET_DEFINE_HUD("pistol_hollow")

/////////////////////////////////////////////////////////////////////////////////////////
// 5mm caseless - 5x40mm caseless - HOS rifle unique
/////////////////////////////////////////////////////////////////////////////////////////

CREATE_PROJECTILE_BASE(fivemm)
	damage = BULLET_DAMAGE_MODERATE
	BULLET_DEFINE_HUD("pistol")
	fire_sound = 'sound/weapons/gunshot2.ogg'
	BULLET_DEFINE_STANDARD_MATERIALS

CREATE_PROJECTILE_RUBBER(fivemm)
	armor_penetration = BULLET_PENETRATION_POOR
	damage = BULLET_DAMAGE_MILD
	agony = BULLET_DAMAGE_HIGH
	check_armour = "melee"
	BULLET_DEFINE_BLUNT

CREATE_PROJECTILE_ARMORPIERCING(fivemm)
	armor_penetration = BULLET_PENETRATION_GREAT
	BULLET_DEFINE_HUD("pistol_ap")

/////////////////////////////////////////////////////////////////////////////////////////
// 5.5mm - 5.5x41mm
/////////////////////////////////////////////////////////////////////////////////////////

CREATE_PROJECTILE_BASE(fivebyfive)
	damage = BULLET_DAMAGE_MODERATE
	BULLET_DEFINE_HUD("rifle")
	fire_sound = 'sound/weapons/gunshot2.ogg'
	BULLET_DEFINE_STANDARD_MATERIALS

CREATE_PROJECTILE_RUBBER(fivebyfive)
	armor_penetration = BULLET_PENETRATION_POOR
	damage = BULLET_DAMAGE_MILD
	BULLET_DEFINE_HUD("rifle_special")
	agony = BULLET_DAMAGE_HIGH
	check_armour = "melee"
	BULLET_DEFINE_BLUNT

CREATE_PROJECTILE_ARMORPIERCING(fivebyfive)
	armor_penetration = BULLET_PENETRATION_GREAT
	BULLET_DEFINE_HUD("rifle_ap")

CREATE_PROJECTILE_HOLLOWPOINT(fivebyfive)
	armor_penetration = BULLET_PENETRATION_POOR
	BULLET_DEFINE_HUD("rifle_heavy")


/////////////////////////////////////////////////////////////////////////////////////////
// 8.6mm - 8.6x63mm
/////////////////////////////////////////////////////////////////////////////////////////

CREATE_PROJECTILE_BASE(eightbysix)
	damage = BULLET_DAMAGE_MODERATE
	BULLET_DEFINE_HUD("rifle")
	fire_sound = 'sound/weapons/gunshot2.ogg'
	BULLET_DEFINE_STANDARD_MATERIALS

CREATE_PROJECTILE_PRACTICE(eightbysix)
	damage = BULLET_DAMAGE_LOW
	BULLET_DEFINE_HUD("rifle")
	BULLET_DEFINE_BLUNT

CREATE_PROJECTILE_RUBBER(eightbysix)
	armor_penetration = BULLET_PENETRATION_POOR
	damage = BULLET_DAMAGE_MILD
	BULLET_DEFINE_HUD("rifle_special")
	agony = BULLET_DAMAGE_HIGH
	check_armour = "melee"
	BULLET_DEFINE_BLUNT

CREATE_PROJECTILE_ARMORPIERCING(eightbysix)
	armor_penetration = BULLET_PENETRATION_GREAT
	BULLET_DEFINE_HUD("rifle_ap")

CREATE_PROJECTILE_HOLLOWPOINT(eightbysix)
	armor_penetration = BULLET_PENETRATION_POOR
	BULLET_DEFINE_HUD("rifle_heavy")


/////////////////////////////////////////////////////////////////////////////////////////
// 10mm caseless cal - 10x45mm caseless
/////////////////////////////////////////////////////////////////////////////////////////

CREATE_PROJECTILE_BASE(colmar)
	damage = BULLET_DAMAGE_MODERATE
	BULLET_DEFINE_HUD("rifle")
	fire_sound = 'sound/weapons/gunshot2.ogg'
	BULLET_DEFINE_STANDARD_MATERIALS

CREATE_PROJECTILE_RUBBER(colmar)
	armor_penetration = BULLET_PENETRATION_POOR
	damage = BULLET_DAMAGE_MILD
	BULLET_DEFINE_HUD("rifle_special")
	agony = BULLET_DAMAGE_HIGH
	check_armour = "melee"
	BULLET_DEFINE_BLUNT

CREATE_PROJECTILE_ARMORPIERCING(colmar)
	armor_penetration = BULLET_PENETRATION_GREAT
	BULLET_DEFINE_HUD("rifle_ap")

CREATE_PROJECTILE_HOLLOWPOINT(colmar)
	armor_penetration = BULLET_PENETRATION_POOR
	BULLET_DEFINE_HUD("rifle_heavy")

/////////////////////////////////////////////////////////////////////////////////////////
// 7.63mm - 7.63x40mm
/////////////////////////////////////////////////////////////////////////////////////////

CREATE_PROJECTILE_BASE(blyat)
	damage = BULLET_DAMAGE_MODERATE
	BULLET_DEFINE_HUD("pistol")
	fire_sound = 'sound/weapons/gunshot2.ogg'
	BULLET_DEFINE_STANDARD_MATERIALS

CREATE_PROJECTILE_RUBBER(blyat)
	armor_penetration = BULLET_PENETRATION_POOR
	damage = BULLET_DAMAGE_MILD
	agony = BULLET_DAMAGE_HIGH
	check_armour = "melee"
	BULLET_DEFINE_BLUNT

CREATE_PROJECTILE_ARMORPIERCING(blyat)
	armor_penetration = BULLET_PENETRATION_GREAT
	BULLET_DEFINE_HUD("pistol_ap")

CREATE_PROJECTILE_HOLLOWPOINT(blyat)
	armor_penetration = BULLET_PENETRATION_POOR
	BULLET_DEFINE_HUD("pistol_hollow")


/////////////////////////////////////////////////////////////////////////////////////////
// 13mm - 13.5x50mm
/////////////////////////////////////////////////////////////////////////////////////////

CREATE_PROJECTILE_BASE(bigblyat)
	damage = BULLET_DAMAGE_MODERATE
	BULLET_DEFINE_HUD("pistol")
	fire_sound = 'sound/weapons/gunshot2.ogg'
	BULLET_DEFINE_STANDARD_MATERIALS

CREATE_PROJECTILE_RUBBER(bigblyat)
	armor_penetration = BULLET_PENETRATION_POOR
	damage = BULLET_DAMAGE_MILD
	agony = BULLET_DAMAGE_HIGH
	check_armour = "melee"
	BULLET_DEFINE_BLUNT

CREATE_PROJECTILE_ARMORPIERCING(bigblyat)
	armor_penetration = BULLET_PENETRATION_GREAT
	BULLET_DEFINE_HUD("pistol_ap")

CREATE_PROJECTILE_HOLLOWPOINT(bigblyat)
	armor_penetration = BULLET_PENETRATION_POOR
	BULLET_DEFINE_HUD("pistol_hollow")

/////////////////////////////////////////////////////////////////////////////////////////
// 14.5mm - 14.5x120mm
/////////////////////////////////////////////////////////////////////////////////////////

CREATE_PROJECTILE_BASE(amr)
	damage = BULLET_DAMAGE_MODERATE
	BULLET_DEFINE_HUD("sniper")
	fire_sound = 'sound/weapons/gunshot2.ogg'
	BULLET_DEFINE_STANDARD_MATERIALS

CREATE_PROJECTILE_ARMORPIERCING(amr)
	armor_penetration = BULLET_PENETRATION_GREAT
	BULLET_DEFINE_HUD("sniper_fire")

/////////////////////////////////////////////////////////////////////////////////////////
// next size
/////////////////////////////////////////////////////////////////////////////////////////





#undef CREATE_PROJECTILE_BASE
#undef CREATE_PROJECTILE_PRACTICE
#undef CREATE_PROJECTILE_RUBBER
#undef CREATE_PROJECTILE_ARMORPIERCING
#undef CREATE_PROJECTILE_HOLLOWPOINT
