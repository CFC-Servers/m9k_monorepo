AddCSLuaFile()
DEFINE_BASECLASS("m9k_scoped_base")

SWEP.Base = "m9k_scoped_base"

if CLIENT then
	SWEP.WepSelectIcon = surface.GetTextureID("vgui/hud/m9k_mp7")
end

SWEP.DrawCrosshair = true

-- Base info
SWEP.PrintName = "HK MP7"
SWEP.Author = "TankNut"

SWEP.Category = "M9K Submachine Guns"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.Slot = 2
SWEP.SlotPos = 48

-- Models
SWEP.ViewModelFlip = true
SWEP.ViewModelFOV = 70

SWEP.ViewModel = Model("models/weapons/c_mp7_silenced.mdl")
SWEP.UseHands = true
SWEP.ViewModelOffsetScale = 1.4164
SWEP.WorldModel = Model("models/weapons/w_mp7_silenced.mdl")

SWEP.HoldType = "ar2"

-- Stats
SWEP.Primary.Ammo = "smg1"
SWEP.Primary.Automatic = true
SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 60

SWEP.Primary.RPM = 950 -- Rounds Per Minute
SWEP.Primary.NumShots = 1 -- Bullets fired per shot
SWEP.Primary.Damage = 24 -- Damage per single bullet

-- Spread
SWEP.Primary.SpreadHip = 0.023 -- Spread when hipfiring
SWEP.Primary.SpreadIronSights = 0.014 -- Spread when fully zoomed in

-- Recoil
SWEP.Primary.KickUp = 0.5 -- Maximum up recoil (rise)
SWEP.Primary.KickDown = 0.3 -- Maximum down recoil (skeet)
SWEP.Primary.KickHorizontal = 0.5 -- Maximum side recoil (koolaid)

-- Sounds
SWEP.Primary.Sound = "Weapon_MP7.single" -- Sound played when firing

-- Aiming
SWEP.Secondary.ScopeZoom = 4 -- Overrides SWEP.Secondary.IronFOV when set
SWEP.Secondary.UseAimpoint = true

SWEP.ScopeScale = 0.7
SWEP.ReticleScale = 0.6

-- Extra modes
SWEP.SelectiveFire = true -- If set, E+R switches between semi and full-auto
SWEP.CanBeSilenced = false -- If set, E+RMB attaches a suppressor
SWEP.AlwaysSilenced = true -- If set, always acts like the weapon is suppressed (disabling muzzle effects)
SWEP.BoltAction = false -- Forces unscoping between shots

if CLIENT then
	-- Viewmodel offsets
	SWEP.CustomIdlePos = Vector(0, -2, -1) -- Applied when the weapon is idle
	SWEP.CustomIdleAng = Vector(0, 0, 0)

	SWEP.SightsPos = Vector(3, -5, 1.5) -- Applied while aiming
	SWEP.SightsAng = Vector(0, 0, 0)

	SWEP.RunSightsPos = Vector(-3.1731, -5.3573, 1.4608) -- Applied while sprinting
	SWEP.RunSightsAng = Vector(-18.7139, -48.1596, 0)
end

list.Add("NPCUsableWeapons", {class = "m9k_mp7", title = SWEP.PrintName, category = "M9K"})
