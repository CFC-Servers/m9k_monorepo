AddCSLuaFile()
DEFINE_BASECLASS("m9k_gun_base")

SWEP.Base = "m9k_gun_base"

if CLIENT then
	SWEP.WepSelectIcon = surface.GetTextureID("vgui/hud/m9k_g3a3")
end

-- Base info
SWEP.PrintName = "HK G3A3"
SWEP.Author = "TankNut"

SWEP.Category = "M9K Assault Rifles"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.Slot = 2
SWEP.SlotPos = 30

-- Models
SWEP.ViewModelFlip = false
SWEP.ViewModelFOV = 70

SWEP.ViewModel = Model("models/weapons/c_hk_g3_rif.mdl")
SWEP.UseHands = true
SWEP.ViewModelOffsetScale = 1.3298
SWEP.WorldModel = Model("models/weapons/w_hk_g3.mdl")

SWEP.HoldType = "ar2"

-- Stats
SWEP.Primary.Ammo = "ar2"
SWEP.Primary.Automatic = true
SWEP.Primary.ClipSize = 20
SWEP.Primary.DefaultClip = 60

SWEP.Primary.RPM = 550 -- Rounds Per Minute
SWEP.Primary.NumShots = 1 -- Bullets fired per shot
SWEP.Primary.Damage = 33 -- Damage per single bullet

-- Spread
SWEP.Primary.SpreadHip = 0.026 -- Spread when hipfiring
SWEP.Primary.SpreadIronSights = 0.016 -- Spread when fully zoomed in

-- Recoil
SWEP.Primary.KickUp = 0.4 -- Maximum up recoil (rise)
SWEP.Primary.KickDown = 0.3 -- Maximum down recoil (skeet)
SWEP.Primary.KickHorizontal = 0.5 -- Maximum side recoil (koolaid)

-- Sounds
SWEP.Primary.Sound = "hk_g3_weapon.Single" -- Sound played when firing

-- Aiming
SWEP.Secondary.IronFOV = 55 -- This sucks, it'll work but SWEP.Secondary.ScopeZoom is better

-- Extra modes
SWEP.SelectiveFire = true -- If set, E+R switches between semi and full-auto
SWEP.CanBeSilenced = false -- If set, E+RMB attaches a suppressor

if CLIENT then
	-- Viewmodel offsets
	SWEP.CustomIdlePos = Vector(1, 0, -1) -- Applied when the weapon is idle
	SWEP.CustomIdleAng = Vector(0, -1, 0)

	SWEP.SightsPos = Vector(0, -1, 0.2) -- Applied while aiming
	SWEP.SightsAng = Vector()

	SWEP.RunSightsPos = Vector(3.384, -3.044, -0.264) -- Applied while sprinting
	SWEP.RunSightsAng = Vector(-7.402, 43.334, 0)
end

list.Add("NPCUsableWeapons", {class = "m9k_g3a3", title = SWEP.PrintName, category = "M9K"})
