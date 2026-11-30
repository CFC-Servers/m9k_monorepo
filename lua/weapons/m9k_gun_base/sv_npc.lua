function SWEP:GetCapabilities()
	return bit.bor(CAP_WEAPON_RANGE_ATTACK1, CAP_INNATE_RANGE_ATTACK1)
end

function SWEP:GetNPCBulletSpread(prof)
	return math.Remap(prof, 1, 4, 10, 5)
end

function SWEP:GetNPCBurstSettings()
	return 2, 5, 1 / (self.Primary.RPM / 60)
end

function SWEP:GetNPCRestTimes()
	return 0.3, 0.6
end
