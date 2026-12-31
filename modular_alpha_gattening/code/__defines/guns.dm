///////////////////////////////////
// Defines
///////////////////////////////////

#define PER_BULLET_MATERIAL_COST 60

// rest of the caliber sizes here
#define CALIBER_TYPE_10MM "tenmm"
#define CALIBER_TYPE_9MM "ninemm"
#define CALIBER_TYPE_11MM "elevenmm"
#define CALIBER_TYPE_46MM "pequeno"
#define CALIBER_TYPE_12MM "shortfifty"
#define CALIBER_TYPE_CL10MM "tencaseless"
#define CALIBER_TYPE_CL11MM "elevencaseless"
#define CALIBER_TYPE_CL15MM "xenomag"
#define CALIBER_TYPE_PS9MM "nineblyat"
#define CALIBER_TYPE_6MM "sixmm"
#define CALIBER_TYPE_R9MM "ninerifle"
#define CALIBER_TYPE_CL5MM "fivemm"
#define CALIBER_TYPE_55MM "fivebyfive"
#define CALIBER_TYPE_86MM "eightbysix"
#define CALIBER_TYPE_RCL10MM "colmar"
#define CALIBER_TYPE_763MM "blyat"
#define CALIBER_TYPE_135MM "bigblyat"
#define CALIBER_TYPE_145MM "amr"


#define BULLET_DEFINE_HUD(hud_str) hud_state = hud_str;
#define BULLET_DEFINE_BLUNT embed_chance = 0;sharp = FALSE;
#define BULLET_DEFINE_STANDARD_MATERIALS matter = list(MAT_STEEL = PER_BULLET_MATERIAL_COST);

// Bullet types
#define BULLET_TYPE_PRACTICE practice
#define BULLET_TYPE_RUBBER rubber
#define BULLET_TYPE_ARMORPIERCING ap
#define BULLET_TYPE_HOLLOWPOINT hp


// Bullet damages
#define BULLET_DAMAGE_MINIMAL 1
#define BULLET_DAMAGE_LOW 5
#define BULLET_DAMAGE_MILD 10
#define BULLET_DAMAGE_MODERATE 20
#define BULLET_DAMAGE_MEDIUM 30
#define BULLET_DAMAGE_HIGH 40
#define BULLET_DAMAGE_VERYHIGH 60
#define BULLET_DAMAGE_EXTREME 75
#define BULLET_DAMAGE_LETHAL 100


// Bullet AP
#define BULLET_PENETRATION_BAD -15
#define BULLET_PENETRATION_POOR -10
#define BULLET_PENETRATION_NONE 0
#define BULLET_PENETRATION_GOOD 10
#define BULLET_PENETRATION_GREAT 15
