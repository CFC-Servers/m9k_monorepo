AddCSLuaFile()
DEFINE_BASECLASS("m9k_base")

--[[
	A note about variable naming for GetOwner():

	ply, owner and npc are used interchangably based on which code paths are reachable for which type, SWEP:Think and Reload never get called by NPC's for example so we can safely assume it'll be a player whereas SWEP:PrimaryFire will be called by NPC's, hence the use of owner in that context.
]]

SWEP.Base = "m9k_base"

SWEP.BounceWeaponIcon = false
SWEP.DrawWeaponInfoBox = false

-- Models
SWEP.ViewModelFlip = false
SWEP.ViewModelFOV = 65

SWEP.ViewModel = Model("models/weapons/v_tct_famas.mdl")
SWEP.WorldModel = Model("models/weapons/w_tct_famas.mdl")

SWEP.HoldType = "ar2"

-- Stats
SWEP.Primary.Ammo = "ar2"
SWEP.Primary.Automatic = true
SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 60

SWEP.Primary.RPM = 950
SWEP.Primary.NumShots = 1
SWEP.Primary.Damage = 29

-- Spread
SWEP.Primary.SpreadHip = 0.025
SWEP.Primary.SpreadIronSights = 0.015

-- Recoil
SWEP.Primary.KickUp = 0.4 -- Maximum up recoil (rise)
SWEP.Primary.KickDown = 0.4 -- Maximum down recoil (skeet)
SWEP.Primary.KickHorizontal = 0.4 -- Maximum side recoil (koolaid)

SWEP.KickUpMultiplier = 2
SWEP.RecoilKickSpeed = 40

-- Sounds
SWEP.Primary.Sound = ""
SWEP.Primary.SilencedSound = ""

-- Do not use
SWEP.Secondary.Ammo = ""
SWEP.Secondary.Automatic = false
SWEP.Secondary.ClipSize = 0
SWEP.Secondary.DefaultClip = 0

-- Aiming
SWEP.Secondary.IronFOV = 55 -- This sucks, it'll work but SWEP.Secondary.ScopeZoom is better
SWEP.Secondary.ScopeZoom = 0 -- Overrides SWEP.Secondary.IronFOV when set

SWEP.IronSightTime = 0.15 -- Time to transition from hipfire to sights
SWEP.ViewModelCorrection = 0.5 -- How much correction to apply to SWEP.ViewModelFOV when zooming, range [0-1]

-- Extra modes
SWEP.SelectiveFire = true -- If set, E+R switches between semi and full-auto
SWEP.CanBeSilenced = false -- If set, E+RMB attaches a suppressor
SWEP.AlwaysSilenced = false -- If set, always acts like the weapon is suppressed (disabling muzzle effects)

-- Viewmodel offsets
SWEP.CustomIdlePos = Vector(0, 0, 0)
SWEP.CustomIdleAng = Vector(0, 0, 0)

SWEP.SightsPos = Vector(0, 0, 0)
SWEP.SightsAng = Vector(0, 0, 0)

SWEP.RunSightsPos = Vector(0, 0, 0)
SWEP.RunSightsAng = Vector(0, 0, 0)

SWEP.CSMuzzleFlashes = true

include("sh_attack.lua")
include("sh_bullet.lua")
include("sh_modes.lua")
include("sh_recoil.lua")
include("sh_reload.lua")
include("sh_running.lua")
include("sh_view.lua")

function SWEP:Initialize()
	BaseClass.Initialize(self)

	self:SetHoldType(self.HoldType)
	self:SetAutomatic(self.Primary.Automatic)

	if CLIENT then
		self.BaseViewModelFOV = self.ViewModelFOV
	end

	self.PendingBulletCallbacks = {}
end

function SWEP:SetupDataTables()
	self:NetworkVar("Float", "FinishReload")
	self:NetworkVar("Float", "NextAction")
	self:NetworkVar("Float", "CheckAmmo")
	self:NetworkVar("Float", "NextIdle")

	self:InterpolatedNetworkVar("RunState")
	self:InterpolatedNetworkVar("AimState")

	self:NetworkVar("Bool", "Running")
	self:NetworkVar("Bool", "Automatic") -- Honestly might be better to make this an int so you can do burst fire
	self:NetworkVar("Bool", "Silencer")

	self:NetworkVar("Angle", "ActiveRecoil")
end

function SWEP:Deploy()
	self:SetHoldType(self.HoldType)
	self:SetActiveRecoil(angle_zero)
	self:SetNextPrimaryFire(self:SetWeaponAnim(self:GetTable(), self:GetSilencer() and ACT_VM_DRAW_SILENCED or ACT_VM_DRAW))

	return true
end

function SWEP:Holster()
	local tab = self:GetTable()
	tab.AbortReload(self, tab) -- Cancel any in-progress reloads

	return true
end

function SWEP:IsEmpty()
	if self:GetMaxClip1() == -1 then
		return self:Ammo1() == 0
	end

	return self:Clip1() <= 0
end

function SWEP:CanPrimaryAttack(tab)
	if tab.IsReloading(self, tab) then
		return false
	end

	if tab.IsEmpty(self) then
		self:EmitSound("Weapon_Pistol.Empty")
		tab.StartReload(self, tab)
		tab.Primary.Automatic = false -- Anti-sound spam

		return false
	end

	if not tab.CanShootWhileRunning and tab.GetRunning(self) then
		return false
	end

	return true
end

function SWEP:TakeAmmo(tab)
	tab.TakePrimaryAmmo(self, 1)
end

function SWEP:PrimaryAttack()
	local tab = self:GetTable()
	if not tab.CanPrimaryAttack(self, tab) then return end

	tab.Primary.Automatic = tab.GetAutomatic(self)

	tab.TakeAmmo(self, tab)
	tab.FireEffects(self, tab)
	tab.FireWeapon(self, tab)

	local delay = 1 / (tab.Primary.RPM / 60)
	self:SetNextPrimaryFire(CurTime() + delay)
	tab.SetCheckAmmo(self, CurTime() + delay)
end

function SWEP:SecondaryAttack()
end

function SWEP:ShouldRunState(tab)
	if tab.CanShootWhileRunning then return false end
	if tab.IsReloading(self, tab) then return false end

	return tab.GetRunning(self)
end

function SWEP:ShouldAimState(tab)
	if tab.GetRunning(self) then return false end

	local ply = self:GetOwner()
	return ply:KeyDown(IN_ATTACK2) and not ply:KeyDown(IN_USE)
end

function SWEP:UpdateStates(tab)
	local running = tab.ShouldRunState(self, tab)
	local aiming = tab.ShouldAimState(self, tab)

	local rate = FrameTime() / tab.IronSightTime
	tab.SetRunState(self, math.Approach(tab.GetRunState(self), running and 1 or 0, rate))
	tab.SetAimState(self, math.Approach(tab.GetAimState(self), aiming and 1 or 0, rate))
end

function SWEP:SetWeaponAnim(tab, act)
	self:SendWeaponAnim(act)

	local finish = CurTime() + self:SequenceDuration()
	tab.SetNextIdle(self, finish)

	return finish
end

-- Important for any code that does prediction-y stuff
function SWEP:PredictionThink(tab)
	tab.UpdateRunning(self, tab)
	tab.UpdateModes(self, tab)
	tab.UpdateRecoil(self, tab)
	tab.UpdateReload(self, tab)

	if tab.GetNextIdle(self) <= CurTime() then
		tab.SetWeaponAnim(self, tab, tab.GetSilencer(self) and ACT_VM_IDLE_SILENCED or ACT_VM_IDLE)
	end
end

function SWEP:Think()
	local tab = self:GetTable()

	-- Alternatively: if SERVER or not game.SinglePlayer() then
	if GetPredictionPlayer():IsValid() then
		tab.PredictionThink(self, tab)
	end

	tab.UpdateStates(self, tab)
end

function SWEP:OnReloaded()
	BaseClass.OnReloaded(self)

	if CLIENT then
		self.BaseViewModelFOV = self.ViewModelFOV
	end
end

local blockedSilencerEvents = {
	[5001] = true, -- CL_EVENT_MUZZLEFLASH0
	[21] = true, -- AE_MUZZLEFLASH
	[22] = true -- AE_NPC_MUZZLEFLASH
}

function SWEP:FireAnimationEvent(pos, ang, event, options, ent)
	local tab = self:GetTable()

	if (tab.AlwaysSilenced or tab.GetSilencer(self)) and blockedSilencerEvents[event] then
		return true
	end

	if CLIENT then -- weapon_base only defines FireAnimationEvent on the client
		return BaseClass.FireAnimationEvent(self, pos, ang, event, options, ent)
	end
end
