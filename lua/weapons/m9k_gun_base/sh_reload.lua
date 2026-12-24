AddCSLuaFile()

local cvar_WeaponStrip = GetConVar("M9KWeaponStrip")

function SWEP:IsReloading()
	return self:GetFinishReload() ~= 0
end

function SWEP:HasReserveAmmo()
	if self.Primary.Ammo == "" then
		return true
	end

	return self:Ammo1() > 0
end

function SWEP:CheckAmmo()
	self:SetCheckAmmo(0)

	if self:Clip1() > 0 then return end

	if self:HasReserveAmmo() then
		self:StartReload()

		return
	end

	-- No ammo
	if cvar_WeaponStrip:GetBool() and SERVER then
		self:StripRemove()
	end
end

function SWEP:CanReload()
	if self:IsReloading() then return false end
	if self:Clip1() >= self:GetMaxClip1() then return false end
	if self:GetNextAction() > CurTime() then return false end

	return self:HasReserveAmmo()
end

function SWEP:StartReload()
	if not self:CanReload() then return end

	local silenced = self:GetSilencer()

	self:GetOwner():SetAnimation(PLAYER_RELOAD)
	self:SetFinishReload(self:SetWeaponAnim(silenced and ACT_VM_RELOAD_SILENCED or ACT_VM_RELOAD, self.ReloadTime))
end

function SWEP:FinishReload()
	self:SetFinishReload(0)

	local clip = self:Clip1()
	local amount = self:GetMaxClip1() - clip

	if self.Primary.Ammo ~= "" then
		amount = math.min(amount, self:Ammo1())
		self:GetOwner():RemoveAmmo(amount, self:GetPrimaryAmmoType())
	end

	self:SetClip1(clip + amount)
end

function SWEP:UpdateReload()
	local finish = self:GetFinishReload()

	if finish > 0 and finish <= CurTime() then
		self:FinishReload()
	end

	local check = self:GetCheckAmmo()

	if check > 0 and check <= CurTime() then
		self:CheckAmmo()
	end
end

-- Hard abort, used for SWEP:Holster()
function SWEP:AbortReload()
	self:SetFinishReload(0)
end

-- Since this has input checks, use StartReload if you want to reload from code
function SWEP:Reload()
	local ply = self:GetOwner()

	-- Don't reload if holding the modifier and only trigger on reload press, not hold
	if ply:KeyDown(IN_USE) or not ply:KeyPressed(IN_RELOAD) then
		return
	end

	self:StartReload()
end
