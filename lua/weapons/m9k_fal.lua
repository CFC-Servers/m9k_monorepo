AddCSLuaFile()
DEFINE_BASECLASS("m9k_gun_base")

SWEP.Base = "m9k_gun_base"

if CLIENT then
	SWEP.WepSelectIcon = surface.GetTextureID("vgui/hud/m9k_fal")
end

-- Base info
SWEP.PrintName = "FN FAL"
SWEP.Author = "TankNut"

SWEP.Category = "M9K Assault Rifles"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.Slot = 2
SWEP.SlotPos = 28

-- Models
SWEP.ViewModelFlip = false
SWEP.ViewModelFOV = 70

SWEP.ViewModel = Model("models/weapons/c_fnfalnato.mdl")
SWEP.UseHands = true
SWEP.ViewModelOffsetScale = 1.3286
SWEP.WorldModel = Model("models/weapons/w_fn_fal.mdl")

SWEP.HoldType = "ar2"

-- Stats
SWEP.Primary.Ammo = "ar2"
SWEP.Primary.Automatic = true
SWEP.Primary.ClipSize = 20
SWEP.Primary.DefaultClip = 60

SWEP.Primary.RPM = 750 -- Rounds Per Minute
SWEP.Primary.NumShots = 1 -- Bullets fired per shot
SWEP.Primary.Damage = 30 -- Damage per single bullet

-- Spread
SWEP.Primary.SpreadHip = 0.02 -- Spread when hipfiring
SWEP.Primary.SpreadIronSights = 0.01 -- Spread when fully zoomed in

-- Recoil
SWEP.Primary.KickUp = 0.5 -- Maximum up recoil (rise)
SWEP.Primary.KickDown = 0.3 -- Maximum down recoil (skeet)
SWEP.Primary.KickHorizontal = 0.5 -- Maximum side recoil (koolaid)

-- Sounds
SWEP.Primary.Sound = "fnfal.Single" -- Sound played when firing

-- Aiming
SWEP.Secondary.IronFOV = 55 -- This sucks, it'll work but SWEP.Secondary.ScopeZoom is better

-- Extra modes
SWEP.SelectiveFire = true -- If set, E+R switches between semi and full-auto
SWEP.CanBeSilenced = false -- If set, E+RMB attaches a suppressor

if CLIENT then
	-- Viewmodel offsets
	SWEP.CustomIdlePos = Vector(0, 0, -1) -- Applied when the weapon is idle
	SWEP.CustomIdleAng = Vector(0, 0, 0)

	SWEP.SightsPos = Vector(-1, 0, 0.5) -- Applied while aiming
	SWEP.SightsAng = Vector(0, 0, 0)

	SWEP.RunSightsPos = Vector(2.598, -3.441, -2.36) -- Applied while sprinting
	SWEP.RunSightsAng = Vector(-7.993, 37.756, -6.89)
end

list.Add("NPCUsableWeapons", {class = "m9k_fal", title = SWEP.PrintName, category = "M9K"})
