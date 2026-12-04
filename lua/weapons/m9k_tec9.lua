AddCSLuaFile()
DEFINE_BASECLASS("m9k_gun_base")

SWEP.Base = "m9k_gun_base"

if CLIENT then
	SWEP.WepSelectIcon = surface.GetTextureID("vgui/hud/m9k_tec9")
end

-- Base info
SWEP.PrintName = "TEC-9"
SWEP.Author = "TankNut"

SWEP.Category = "M9K Submachine Guns"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.Slot = 2
SWEP.SlotPos = 53

-- Models
SWEP.ViewModelFlip = true
SWEP.ViewModelFOV = 70

SWEP.ViewModel = Model("models/weapons/c_tec_9_smg.mdl")
SWEP.UseHands = true
SWEP.ViewModelOffsetScale = 1.4164
SWEP.WorldModel = Model("models/weapons/w_intratec_tec9.mdl")

SWEP.HoldType = "ar2"

-- Stats
SWEP.Primary.Ammo = "smg1"
SWEP.Primary.Automatic = true
SWEP.Primary.ClipSize = 32
SWEP.Primary.DefaultClip = 64

SWEP.Primary.RPM = 825 -- Rounds Per Minute
SWEP.Primary.NumShots = 1 -- Bullets fired per shot
SWEP.Primary.Damage = 17 -- Damage per single bullet

-- Spread
SWEP.Primary.SpreadHip = 0.029 -- Spread when hipfiring
SWEP.Primary.SpreadIronSights = 0.019 -- Spread when fully zoomed in

-- Recoil
SWEP.Primary.KickUp = 0.2 -- Maximum up recoil (rise)
SWEP.Primary.KickDown = 0.3 -- Maximum down recoil (skeet)
SWEP.Primary.KickHorizontal = 0.1 -- Maximum side recoil (koolaid)

-- Sounds
SWEP.Primary.Sound = "Weapon_Tec9.Single" -- Sound played when firing

-- Aiming
SWEP.Secondary.IronFOV = 60 -- This sucks, it'll work but SWEP.Secondary.ScopeZoom is better

-- Extra modes
SWEP.SelectiveFire = false -- If set, E+R switches between semi and full-auto
SWEP.CanBeSilenced = false -- If set, E+RMB attaches a suppressor

if CLIENT then
	-- Viewmodel offsets
	SWEP.CustomIdlePos = Vector(1, 0, -1) -- Applied when the weapon is idle
	SWEP.CustomIdleAng = Vector(0, -1, 0)

	SWEP.SightsPos = Vector(2.5, 0, 0) -- Applied while aiming
	SWEP.SightsAng = Vector(0, -1, 0)

	SWEP.RunSightsPos = Vector(-5.434, -1.181, -1) -- Applied while sprinting
	SWEP.RunSightsAng = Vector(-6.89, -42.166, 0)
end

list.Add("NPCUsableWeapons", {class = "m9k_tec9", title = SWEP.PrintName, category = "M9K"})
