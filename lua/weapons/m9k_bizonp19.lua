AddCSLuaFile()
DEFINE_BASECLASS("m9k_gun_base")

SWEP.Base = "m9k_gun_base"

if CLIENT then
	SWEP.WepSelectIcon = surface.GetTextureID("vgui/hud/m9k_bizonp19")
end

-- Base info
SWEP.PrintName = "Bizon PP19"
SWEP.Author = "TankNut"

SWEP.Category = "M9K Submachine Guns"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.Slot = 2
SWEP.SlotPos = 42

-- Models
SWEP.ViewModelFlip = true
SWEP.ViewModelFOV = 65

SWEP.ViewModel = Model("models/weapons/c_bizon19.mdl")
SWEP.UseHands = true
SWEP.ViewModelOffsetScale = 1.4164
SWEP.WorldModel = Model("models/weapons/w_pp19_bizon.mdl")

SWEP.HoldType = "ar2"

-- Stats
SWEP.Primary.Ammo = "smg1"
SWEP.Primary.Automatic = true
SWEP.Primary.ClipSize = 64
SWEP.Primary.DefaultClip = 128

SWEP.Primary.RPM = 675 -- Rounds Per Minute
SWEP.Primary.NumShots = 1 -- Bullets fired per shot
SWEP.Primary.Damage = 19 -- Damage per single bullet

-- Spread
SWEP.Primary.SpreadHip = 0.02 -- Spread when hipfiring
SWEP.Primary.SpreadIronSights = 0.015 -- Spread when fully zoomed in

-- Recoil
SWEP.Primary.KickUp = 0.6 -- Maximum up recoil (rise)
SWEP.Primary.KickDown = 0.4 -- Maximum down recoil (skeet)
SWEP.Primary.KickHorizontal = 0.5 -- Maximum side recoil (koolaid)

-- Sounds
SWEP.Primary.Sound = "Weapon_P19.Single" -- Sound played when firing

-- Aiming
SWEP.Secondary.IronFOV = 60 -- This sucks, it'll work but SWEP.Secondary.ScopeZoom is better

-- Extra modes
SWEP.SelectiveFire = true -- If set, E+R switches between semi and full-auto
SWEP.CanBeSilenced = false -- If set, E+RMB attaches a suppressor

if CLIENT then
	-- Viewmodel offsets
	SWEP.CustomIdlePos = Vector(0, 0, -1) -- Applied when the weapon is idle
	SWEP.CustomIdleAng = Vector(0, 0, 0)

	SWEP.SightsPos = Vector(1, 0, 0) -- Applied while aiming
	SWEP.SightsAng = Vector(0, 0, 0)

	SWEP.RunSightsPos = Vector(-2.3095, 0.0514, 0.3965) -- Applied while sprinting
	SWEP.RunSightsAng = Vector(-19.8471, -33.9181, 10)
end

list.Add("NPCUsableWeapons", {class = "m9k_bizonp19", title = SWEP.PrintName, category = "M9K"})
