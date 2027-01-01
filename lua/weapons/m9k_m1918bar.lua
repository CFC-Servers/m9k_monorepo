AddCSLuaFile()
DEFINE_BASECLASS("m9k_gun_base")

SWEP.Base = "m9k_gun_base"

if CLIENT then
	SWEP.WepSelectIcon = surface.GetTextureID("vgui/hud/m9k_m1918bar")
end

-- Base info
SWEP.PrintName = "M1918 BAR"
SWEP.Author = "TankNut"

SWEP.Category = "M9K Machine Guns"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.Slot = 3
SWEP.SlotPos = 36

-- Models
SWEP.ViewModelFlip = true
SWEP.ViewModelFOV = 65

SWEP.ViewModel = Model("models/weapons/c_m1918bar.mdl")
SWEP.UseHands = true
SWEP.ViewModelOffsetScale = 1.3543
SWEP.WorldModel = Model("models/weapons/w_m1918_bar.mdl")

SWEP.HoldType = "ar2"

-- Stats
SWEP.Primary.Ammo = "ar2"
SWEP.Primary.Automatic = true
SWEP.Primary.ClipSize = 20
SWEP.Primary.DefaultClip = 60

SWEP.Primary.RPM = 450 -- Rounds Per Minute
SWEP.Primary.NumShots = 1 -- Bullets fired per shot
SWEP.Primary.Damage = 40 -- Damage per single bullet

-- Spread
SWEP.Primary.SpreadHip = 0.025 -- Spread when hipfiring
SWEP.Primary.SpreadIronSights = 0.015 -- Spread when fully zoomed in

-- Recoil
SWEP.Primary.KickUp = 0.6 -- Maximum up recoil (rise)
SWEP.Primary.KickDown = 0.4 -- Maximum down recoil (skeet)
SWEP.Primary.KickHorizontal = 0.5 -- Maximum side recoil (koolaid)

-- Sounds
SWEP.Primary.Sound = "Weapon_bar1.Single" -- Sound played when firing

-- Aiming
SWEP.Secondary.IronFOV = 65 -- This sucks, it'll work but SWEP.Secondary.ScopeZoom is better

-- Extra modes
SWEP.SelectiveFire = false -- If set, E+R switches between semi and full-auto
SWEP.CanBeSilenced = false -- If set, E+RMB attaches a suppressor

if CLIENT then
	-- Viewmodel offsets
	SWEP.CustomIdlePos = Vector(0, 0, -1) -- Applied when the weapon is idle
	SWEP.CustomIdleAng = Vector(0, 0, 0)

	SWEP.SightsPos = Vector(1, 0, 0) -- Applied while aiming
	SWEP.SightsAng = Vector()

	SWEP.RunSightsPos = Vector(-7.049, -8.525, -2.132) -- Applied while sprinting
	SWEP.RunSightsAng = Vector(0, -58.526, 0)
end

list.Add("NPCUsableWeapons", {class = "m9k_m1918bar", title = SWEP.PrintName, category = "M9K"})
