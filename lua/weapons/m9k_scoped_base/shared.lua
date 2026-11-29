AddCSLuaFile()
DEFINE_BASECLASS("m9k_gun_base")

SWEP.Base = "m9k_gun_base"

SWEP.DrawCrosshair = false

SWEP.ViewModelFlip = false
SWEP.ViewModelFOV = 70

SWEP.ViewModel = Model("models/weapons/v_m98bravo.mdl")
SWEP.WorldModel = Model("models/weapons/w_barrett_m98b.mdl")

SWEP.HoldType = "ar2"

SWEP.Primary.Ammo = "SniperPenetratedRound"
SWEP.Primary.Automatic = false
SWEP.Primary.ClipSize = 10
SWEP.Primary.DefaultClip = 60

SWEP.Primary.RPM = 50
SWEP.Primary.NumShots = 1
SWEP.Primary.Damage = 90

SWEP.Primary.SpreadHip = 0.001
SWEP.Primary.SpreadIronSights = 0.0001

SWEP.Primary.KickUp = 1 -- Maximum up recoil (rise)
SWEP.Primary.KickDown = 1 -- Maximum down recoil (skeet)
SWEP.Primary.KickHorizontal = 1 -- Maximum side recoil (koolaid)

SWEP.KickUpMultiplier = 2
SWEP.RecoilKickSpeed = 40

SWEP.Primary.Sound = "M98.Single"

SWEP.Secondary.IronFOV = 55 -- This sucks, it'll work but SWEP.Secondary.ScopeZoom is better
SWEP.Secondary.ScopeZoom = 9 -- Overrides SWEP.Secondary.IronFOV when set

-- Complete ass, but backwards compat
SWEP.Secondary.UseACOG = false
SWEP.Secondary.UseMilDot = false
SWEP.Secondary.UseSVD = false
SWEP.Secondary.UseParabolic = false
SWEP.Secondary.UseElcan = false
SWEP.Secondary.UseGreenDuplex = false
SWEP.Secondary.UseAimpoint = false
SWEP.Secondary.UseMatador = false

SWEP.SelectiveFire = false
SWEP.CanBeSilenced = false
SWEP.BoltAction = true

SWEP.IronSightTime = 0.15
SWEP.ViewModelCorrection = 0.5 -- How much correction to apply to SWEP.ViewModelFOV when zooming, range [0-1]

SWEP.CustomIdlePos = Vector(0, 0, 0)
SWEP.CustomIdleAng = Vector(0, 0, 0)
SWEP.SightsPos = Vector(-2.196, -2, 1)
SWEP.SightsAng = Vector(0, 0, 0)
SWEP.RunSightsPos = Vector(3.714, -3.714, 0.286)
SWEP.RunSightsAng = Vector(-7, 43, 0)

SWEP.ScopeScale = 0.7
SWEP.ReticleScale = 0.5

function SWEP:SetupDataTables()
	BaseClass.SetupDataTables(self)
	self:NetworkVar("Float", "LastFire")
end

function SWEP:Deploy()
	self:SetLastFire(0)
	return BaseClass.Deploy(self)
end

function SWEP:FireWeapon(tab)
	BaseClass.FireWeapon(self, tab)
	tab.SetLastFire(self, CurTime())
end

function SWEP:IsBolting(tab)
	if not tab.BoltAction then return false end

	local timeSince = CurTime() - tab.GetLastFire(self)
	local delay = 1 / (tab.Primary.RPM / 60)

	-- You'll be able to fire 0.05 seconds after finishing scoping back in
	return timeSince > 0.2 and timeSince < delay - (tab.IronSightTime + 0.05)
end

function SWEP:ShouldAimState(tab)
	if tab.IsBolting(self, tab) then return false end
	if tab.IsReloading(self, tab) then return false end

	return BaseClass.ShouldAimState(self, tab)
end

if SERVER then
	return
end

function SWEP:InScope(tab)
	return tab.ShouldAimState(self, tab)
end

function SWEP:PreDrawViewModel(vm, ply, weapon, flags)
	local tab = self:GetTable()

	if tab.InScope(self, tab) then
		return true
	end

	return BaseClass.PreDrawViewModel(self, vm, ply, weapon, flags)
end

function SWEP:DrawScope(tab, texture)
	local scrW = ScrW()
	local scrH = ScrH()

	local size = (scrH + 1) * tab.ScopeScale

	surface.SetTexture(texture)
	surface.DrawTexturedRect(scrW * 0.5 - size, scrH * 0.5 - size, size * 2, size * 2)
end

function SWEP:DrawReticle(tab, texture1, texture2)
	local scrW = ScrW()
	local scrH = ScrH()

	-- No idea what this magic number is
	local divider = 1.7579 / tab.ReticleScale
	local size = scrH / divider / 2
	local x = (scrW * 0.5) - size
	local y = (scrH * 0.5) - size

	surface.SetTexture(texture1)
	surface.DrawTexturedRect(x, y, size * 2, size * 2)

	if texture2 then
		surface.SetTexture(texture2)
		surface.DrawTexturedRect(x, y, size * 2, size * 2)
	end
end

local gdcw_closedsight = surface.GetTextureID("scope/gdcw_closedsight")
local gdcw_acogchevron = surface.GetTextureID("scope/gdcw_acogchevron")
local gdcw_acogcross = surface.GetTextureID("scope/gdcw_acogcross")
local gdcw_scopesight = surface.GetTextureID("scope/gdcw_scopesight")
local gdcw_svdsight = surface.GetTextureID("scope/gdcw_svdsight")
local gdcw_parabolicsight = surface.GetTextureID("scope/gdcw_parabolicsight")
local gdcw_elcanreticle = surface.GetTextureID("scope/gdcw_elcanreticle")
local gdcw_elcansight = surface.GetTextureID("scope/gdcw_elcansight")
local gdcw_nvgilluminatedduplex = surface.GetTextureID("scope/gdcw_nvgilluminatedduplex")
local aimpoint = surface.GetTextureID("scope/aimpoint")
local rocketscope = surface.GetTextureID("scope/rocketscope")

function SWEP:DrawHUD()
	if self:GetOwner():InVehicle() then
		return
	end

	local tab = self:GetTable()

	if not tab.InScope(self, tab) then
		return
	end

	-- Everyone uses the same draw color
	surface.SetDrawColor(0, 0, 0, 255)
	local secondary = tab.Secondary

	if secondary.UseACOG then
		tab.DrawScope(self, tab, gdcw_closedsight)
		tab.DrawReticle(self, tab, gdcw_acogchevron, gdcw_acogcross)
	elseif secondary.UseMilDot then
		tab.DrawScope(self, tab, gdcw_scopesight)
	elseif secondary.UseSVD then
		tab.DrawScope(self, tab, gdcw_svdsight)
	elseif secondary.UseParabolic then
		tab.DrawScope(self, tab, gdcw_parabolicsight)
	elseif secondary.UseElcan then
		tab.DrawReticle(self, tab, gdcw_elcanreticle)
		tab.DrawScope(self, tab, gdcw_elcansight)
	elseif secondary.UseGreenDuplex then
		tab.DrawReticle(self, tab, gdcw_nvgilluminatedduplex)
		tab.DrawScope(self, tab, gdcw_closedsight)
	elseif secondary.UseAimpoint then
		tab.DrawReticle(self, tab, aimpoint)
		tab.DrawScope(self, tab, gdcw_closedsight)
	elseif secondary.UseMatador then
		tab.DrawScope(self, tab, rocketscope)
	end
end

function SWEP:DoDrawCrosshair(x, y)
	local tab = self:GetTable()

	if tab.InScope(self, tab) then
		return true
	end

	return BaseClass.DoDrawCrosshair(self, x, y)
end
