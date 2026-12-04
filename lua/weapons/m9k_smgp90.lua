AddCSLuaFile()
DEFINE_BASECLASS("m9k_gun_base")

SWEP.Base = "m9k_gun_base"

if CLIENT then
	SWEP.WepSelectIcon = surface.GetTextureID("vgui/hud/m9k_smgp90")
end

-- Base info
SWEP.PrintName = "FN P90"
SWEP.Author = "TankNut"

SWEP.Category = "M9K Submachine Guns"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.Slot = 2
SWEP.SlotPos = 51

-- Models
SWEP.ViewModelFlip = true
SWEP.ViewModelFOV = 65

SWEP.ViewModel = Model("models/weapons/c_p90_smg.mdl")
SWEP.UseHands = true
SWEP.ViewModelOffsetScale = 1.3329
SWEP.WorldModel = Model("models/weapons/w_fn_p90.mdl")

SWEP.HoldType = "rpg"

-- Stats
SWEP.Primary.Ammo = "smg1"
SWEP.Primary.Automatic = true
SWEP.Primary.ClipSize = 50
SWEP.Primary.DefaultClip = 100

SWEP.Primary.RPM = 900 -- Rounds Per Minute
SWEP.Primary.NumShots = 1 -- Bullets fired per shot
SWEP.Primary.Damage = 18 -- Damage per single bullet

-- Spread
SWEP.Primary.SpreadHip = 0.032 -- Spread when hipfiring
SWEP.Primary.SpreadIronSights = 0.02 -- Spread when fully zoomed in

-- Recoil
SWEP.Primary.KickUp = 0.6 -- Maximum up recoil (rise)
SWEP.Primary.KickDown = 0.4 -- Maximum down recoil (skeet)
SWEP.Primary.KickHorizontal = 0.5 -- Maximum side recoil (koolaid)

-- Sounds
SWEP.Primary.Sound = "P90_weapon.single" -- Sound played when firing

-- Aiming
SWEP.Secondary.IronFOV = 60 -- This sucks, it'll work but SWEP.Secondary.ScopeZoom is better

-- Extra modes
SWEP.SelectiveFire = true -- If set, E+R switches between semi and full-auto
SWEP.CanBeSilenced = false -- If set, E+RMB attaches a suppressor

if CLIENT then
	-- Viewmodel offsets
	SWEP.CustomIdlePos = Vector(0, 0, 0) -- Applied when the weapon is idle
	SWEP.CustomIdleAng = Vector(0, 0, 0)

	SWEP.SightsPos = Vector(1, 0, 1.2) -- Applied while aiming
	SWEP.SightsAng = Vector(1, 0, 0)

	SWEP.RunSightsPos = Vector(-1.3095, -2, 1) -- Applied while sprinting
	SWEP.RunSightsAng = Vector(-15.8471, -33.9181, 10)
end

list.Add("NPCUsableWeapons", {class = "m9k_smgp90", title = SWEP.PrintName, category = "M9K"})
