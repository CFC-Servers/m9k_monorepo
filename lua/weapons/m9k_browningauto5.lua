AddCSLuaFile()
DEFINE_BASECLASS("m9k_shotty_base")

SWEP.Base = "m9k_shotty_base"

if CLIENT then
	SWEP.WepSelectIcon = surface.GetTextureID("vgui/hud/m9k_browningauto5")
end

-- Base info
SWEP.PrintName = "Browning Auto 5"
SWEP.Author = "TankNut"

SWEP.Category = "M9K Shotguns"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.Slot = 3
SWEP.SlotPos = 32

-- Models
SWEP.ViewModelFlip = true
SWEP.ViewModelFOV = 70

SWEP.ViewModel = Model("models/weapons/c_brown_auto5.mdl")
SWEP.UseHands = true
SWEP.ViewModelOffsetScale = 1.3364
SWEP.WorldModel = Model("models/weapons/w_browning_auto.mdl")

SWEP.HoldType = "shotgun"

-- Stats
SWEP.Primary.Ammo = "buckshot"
SWEP.Primary.Automatic = false
SWEP.Primary.ClipSize = 6
SWEP.Primary.DefaultClip = 30

SWEP.Primary.RPM = 250 -- Rounds Per Minute
SWEP.Primary.NumShots = 9 -- Bullets fired per shot
SWEP.Primary.Damage = 10 -- Damage per single bullet

-- Spread
SWEP.Primary.SpreadHip = 0.03 -- Spread when hipfiring
SWEP.Primary.SpreadIronSights = 0.03 -- Spread when fully zoomed in

-- Recoil
SWEP.Primary.KickUp = 1 -- Maximum up recoil (rise)
SWEP.Primary.KickDown = 0.8 -- Maximum down recoil (skeet)
SWEP.Primary.KickHorizontal = 0.6 -- Maximum side recoil (koolaid)

-- Sounds
SWEP.Primary.Sound = "Weapon_a5.Single" -- Sound played when firing

-- Aiming
SWEP.Secondary.IronFOV = 60 -- This sucks, it'll work but SWEP.Secondary.ScopeZoom is better

-- Extra modes
SWEP.SelectiveFire = false -- If set, E+R switches between semi and full-auto
SWEP.CanBeSilenced = false -- If set, E+RMB attaches a suppressor
SWEP.ShellTime = 0.35 -- Overrides the time it takes to reload a shell

if CLIENT then
	-- Viewmodel offsets
	SWEP.CustomIdlePos = Vector(-1, 0, -1) -- Applied when the weapon is idle
	SWEP.CustomIdleAng = Vector(0, 0, 0)

	SWEP.SightsPos = Vector(1, 0, 0) -- Applied while aiming
	SWEP.SightsAng = Vector(0, 0, 0)

	SWEP.RunSightsPos = Vector(-3.116, -3.935, 0.492) -- Applied while sprinting
	SWEP.RunSightsAng = Vector(-19.894, -47.624, 10.902)
end

list.Add("NPCUsableWeapons", {class = "m9k_browningauto5", title = SWEP.PrintName, category = "M9K"})
