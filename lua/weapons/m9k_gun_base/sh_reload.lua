AddCSLuaFile()

local cvar_WeaponStrip = GetConVar("M9KWeaponStrip")

function SWEP:IsReloading(tab)
	return tab.GetFinishReload(self) ~= 0
end

function SWEP:CheckAmmo(tab)
	tab.SetCheckAmmo(self, 0)

	if self:Clip1() > 0 then
		return
	end

	if self:Ammo1() > 0 then
		tab.StartReload(self, tab)
		return
	end

	-- No ammo
	if SERVER and cvar_WeaponStrip:GetBool() then
		local ply = self:GetOwner()

		timer.Simple(0, function()
			if self:IsValid() and ply:IsValid() then
				ply:StripWeapon(self:GetClass())
			end
		end)
	end
end

function SWEP:CanReload(tab)
	if tab.IsReloading(self, tab) then return false end
	if self:Clip1() >= self:GetMaxClip1() then return false end
	if self:Ammo1() == 0 then return false end

	return true
end

function SWEP:StartReload(tab)
	if not tab.CanReload(self, tab) then return end

	self:GetOwner():SetAnimation(PLAYER_RELOAD)
	self:SetFinishReload(tab.SetWeaponAnim(self, tab, tab.GetSilencer(self) and ACT_VM_RELOAD_SILENCED or ACT_VM_RELOAD))
end

function SWEP:FinishReload(tab)
	tab.SetFinishReload(self, 0)

	local clip = self:Clip1()
	local amount = math.min(self:GetMaxClip1() - clip, self:Ammo1())

	self:GetOwner():RemoveAmmo(amount, self:GetPrimaryAmmoType())
	self:SetClip1(clip + amount)
end

function SWEP:UpdateReload(tab)
	local finish = tab.GetFinishReload(self)

	if finish > 0 and finish <= CurTime() then
		tab.FinishReload(self, tab)
	end

	local check = tab.GetCheckAmmo(self)

	if check > 0 and check <= CurTime() then
		tab.CheckAmmo(self, tab)
	end
end

-- Hard abort, used for SWEP:Holster()
function SWEP:AbortReload(tab)
	tab.SetFinishReload(self, 0)
end

-- Since this has input checks, use StartReload if you want to reload from code
function SWEP:Reload()
	local ply = self:GetOwner()

	-- Don't reload if holding the modifier and only trigger on reload press, not hold
	if ply:KeyDown(IN_USE) or not ply:KeyPressed(IN_RELOAD) then
		return
	end

	local tab = self:GetTable()
	tab.StartReload(self, tab)
end
