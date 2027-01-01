AddCSLuaFile()
DEFINE_BASECLASS("m9k_nade_base")

SWEP.Base = "m9k_nade_base"

if CLIENT then
	SWEP.WepSelectIcon = surface.GetTextureID("vgui/hud/m9k_m61_frag")
end

-- Base info
SWEP.PrintName = "Frag Grenade"
SWEP.Author = "TankNut"

SWEP.Category = "M9K Specialties"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.Slot = 4
SWEP.SlotPos = 21

-- Models
SWEP.ViewModelFlip = true
SWEP.ViewModelFOV = 70

SWEP.ViewModel = Model("models/weapons/c_m61_frag.mdl")
SWEP.UseHands = true
SWEP.WorldModel = Model("models/weapons/w_grenade.mdl")

-- Stats
SWEP.Primary.Ammo = "Grenade"

SWEP.GrenadeClass = "m9k_thrown_m61"

SWEP.VElements = {{
	Model = Model("models/weapons/w_m61_fraggynade.mdl"),
	Bone = "v_weapon.Flashbang_Parent",
	Pos = Vector(0.258, -1.751, 0.719),
	Ang = Angle(-95.096, 12.285, -97.221),
	Scale = Vector(1.331, 1.331, 1.331)
}}

SWEP.WElements = {{
	Model = Model("models/weapons/w_m61_fraggynade.mdl"),
	Bone = "ValveBiped.Bip01_R_Hand",
	Pos = Vector(3.611, -1.751, -2.003),
	Ang = Angle(143.148, -5.699, 0),
	Scale = Vector(1.348, 1.348, 1.348)
}}

