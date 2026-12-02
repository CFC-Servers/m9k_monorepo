hook.Add("EntityTakeDamage", "m9k_melee", function(ent, dmg)
	if not ent:IsPlayer() then
		return
	end

	local weapon = ent:GetActiveWeapon()
	if not weapon:IsValid() or not weapons.IsBasedOn(weapon:GetClass(), "m9k_melee_base") then
		return
	end

	local damageType = dmg:GetDamageType()
	if damageType != DMG_CLUB and damageType != DMG_SLASH then
		return
	end

	local state = weapon:GetBlockState()
	if state == 0 then
		return
	end

	if damageType == DMG_SLASH then
		ent:EmitSound("weapons/blades/clash.ogg")
	end

	dmg:ScaleDamage(1 - (state * weapon.BlockAmount))
	ent:SetVelocity(dmg:GetDamageForce() / 85) -- Players in source have a mass of 85
end)
