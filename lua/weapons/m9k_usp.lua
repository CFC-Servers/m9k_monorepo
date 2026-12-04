AddCSLuaFile()
DEFINE_BASECLASS("m9k_gun_base")

SWEP.Base = "m9k_gun_base"

if CLIENT then
	SWEP.WepSelectIcon = surface.GetTextureID("vgui/hud/m9k_usp")
end

-- Base info
SWEP.PrintName = "HK USP"
SWEP.Author = "TankNut"

SWEP.Category = "M9K Pistols"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.Slot = 1
SWEP.SlotPos = 34

-- Models
SWEP.ViewModelFlip = false
SWEP.ViewModelFOV = 65

SWEP.ViewModel = Model("models/weapons/c_pist_fokkususp.mdl")
SWEP.UseHands = true
SWEP.ViewModelOffsetScale = 1.3307
SWEP.WorldModel = Model("models/weapons/w_pist_fokkususp.mdl")

SWEP.HoldType = "pistol"

-- Stats
SWEP.Primary.Ammo = "pistol"
SWEP.Primary.Automatic = false
SWEP.Primary.ClipSize = 15
SWEP.Primary.DefaultClip = 45

SWEP.Primary.RPM = 750 -- Rounds Per Minute
SWEP.Primary.NumShots = 1 -- Bullets fired per shot
SWEP.Primary.Damage = 16 -- Damage per single bullet

-- Spread
SWEP.Primary.SpreadHip = 0.02 -- Spread when hipfiring
SWEP.Primary.SpreadIronSights = 0.01 -- Spread when fully zoomed in

-- Recoil
SWEP.Primary.KickUp = 0.3 -- Maximum up recoil (rise)
SWEP.Primary.KickDown = 0.3 -- Maximum down recoil (skeet)
SWEP.Primary.KickHorizontal = 0.3 -- Maximum side recoil (koolaid)

-- Sounds
SWEP.Primary.Sound = "Weapon_fokkususp.Single" -- Sound played when firing

-- Aiming
SWEP.Secondary.IronFOV = 55 -- This sucks, it'll work but SWEP.Secondary.ScopeZoom is better

-- Extra modes
SWEP.SelectiveFire = false -- If set, E+R switches between semi and full-auto
SWEP.CanBeSilenced = false -- If set, E+RMB attaches a suppressor

if CLIENT then
	-- Viewmodel offsets
	SWEP.CustomIdlePos = Vector(0, 2, 0) -- Applied when the weapon is idle
	SWEP.CustomIdleAng = Vector(-1, 0, -1)

	SWEP.SightsPos = Vector(-2.5, 2, 0.5) -- Applied while aiming
	SWEP.SightsAng = Vector(-1, 0.2, -5)

	SWEP.RunSightsPos = Vector(2.444, -7.823, -6.27) -- Applied while sprinting
	SWEP.RunSightsAng = Vector(60.695, 0, 0)
end

list.Add("NPCUsableWeapons", {class = "m9k_usp", title = SWEP.PrintName, category = "M9K"})
