AddCSLuaFile()

local SPRINT_MASK = bit.bor(IN_MOVELEFT, IN_MOVERIGHT, IN_FORWARD, IN_BACK)

local function isRunning(self)
	local ply = self:GetOwner()

	-- Also acts as a NULL check
	if not ply:IsPlayer() then return false end

	return ply:IsSprinting() and ply:KeyDown(SPRINT_MASK)
end

function SWEP:UpdateRunning(tab)
	local running = isRunning(self)

	if running ~= tab.GetRunning(self) then
		self[running and "StartRunning" or "StopRunning"](self, tab)
		tab.SetRunning(self, running)
	end
end

function SWEP:StartRunning(tab)
end

function SWEP:StopRunning(tab)
	if not tab.CanShootWhileRunning then
		self:SetNextPrimaryFire(CurTime() + tab.IronSightTime + 0.05)
	end
end
