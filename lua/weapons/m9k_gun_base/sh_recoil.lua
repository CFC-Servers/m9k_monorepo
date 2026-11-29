AddCSLuaFile()

function SWEP:AddRecoil(tab)
	local pitch = util.SharedRandom("m9k_recoil_pitch", -tab.Primary.KickDown, -tab.Primary.KickUp * tab.KickUpMultiplier)
	local yaw = util.SharedRandom("m9k_recoil_yaw", -tab.Primary.KickHorizontal, tab.Primary.KickHorizontal)

	-- Ironsight code here
	local recoil = tab.GetActiveRecoil(self) + Angle(pitch, yaw, 0)
	recoil:Normalize()

	tab.SetActiveRecoil(self, recoil)
end

function SWEP:UpdateRecoil(tab)
	local decay = math.exp(-tab.RecoilKickSpeed * FrameTime())
	local oldRecoil = tab.GetActiveRecoil(self)
	oldRecoil:Normalize()

	local newRecoil = oldRecoil * decay
	tab.SetActiveRecoil(self, newRecoil)

	oldRecoil:Sub(newRecoil)

	if (CLIENT or game.SinglePlayer()) and IsFirstTimePredicted() then
		local ply = self:GetOwner()
		local ang = ply:EyeAngles()
		ang:Add(oldRecoil)

		ply:SetEyeAngles(ang)
	end
end
