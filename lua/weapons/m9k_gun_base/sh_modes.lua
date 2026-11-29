AddCSLuaFile()

function SWEP:ToggleFiremode(tab)
	local automatic = not tab.GetAutomatic(self)
	tab.SetAutomatic(self, automatic)

	if SERVER then
		self:GetOwner():PrintMessage(HUD_PRINTTALK, automatic and "Automatic selected." or "Semi-automatic selected.")
	end

	tab.SetNextAction(self, CurTime() + 0.2)
	self:EmitSound("Weapon_AR2.Empty")
end

function SWEP:ToggleSilencer(tab)
	local silenced = not tab.GetSilencer(self)
	tab.SetSilencer(self, silenced)
	tab.SetNextAction(self, tab.SetWeaponAnim(self, tab, silenced and ACT_VM_ATTACH_SILENCER or ACT_VM_DETACH_SILENCER))
end

function SWEP:UpdateModes(tab)
	if tab.GetNextAction(self) > CurTime() then
		return
	end

	local ply = self:GetOwner()

	if ply:KeyDown(IN_USE) then
		if tab.SelectiveFire and ply:KeyPressed(IN_RELOAD) then
			tab.ToggleFiremode(self, tab)
		end

		if tab.CanBeSilenced and ply:KeyPressed(IN_ATTACK2) then
			tab.ToggleSilencer(self, tab)
		end
	end
end
