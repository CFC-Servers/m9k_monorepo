AddCSLuaFile()
DEFINE_BASECLASS("m9k_base")

SWEP.Base = "m9k_base"

SWEP.BounceWeaponIcon = false
SWEP.DrawWeaponInfoBox = false

SWEP.ViewModelFlip = true
SWEP.ViewModelFOV = 70
SWEP.ViewModel = Model("models/weapons/v_invisible_nade.mdl")
SWEP.WorldModel = Model("models/weapons/w_grenade.mdl")

SWEP.Primary.Ammo = "Grenade"
SWEP.Primary.Automatic = false
SWEP.Primary.ClipSize = -1
SWEP.Primary.DefaultClip = 1

SWEP.Secondary.Ammo = ""
SWEP.Secondary.Automatic = false
SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = 0

SWEP.GrenadeClass = "m9k_thrown_m61"

function SWEP:Initialize()
	BaseClass.Initialize(self)

	self:SetHoldType("normal")
end

function SWEP:SetupDataTables()
	self:NetworkVar("Bool", "Roll")
	self:NetworkVar("Float", "ThrowTime")
	self:NetworkVar("Float", "ReloadTime")
end

function SWEP:Deploy()
	self:SetHoldType("normal")
	self:SendWeaponAnim(ACT_VM_DRAW)
	self:SetNextPrimaryFire(CurTime() + self:SequenceDuration())

	return true
end

function SWEP:Holster()
	self:SetThrowTime(0)
	self:SetReloadTime(0)

	return true
end

function SWEP:PrimeThrow(tab, roll)
	if tab.GetThrowTime(self) ~= 0 or tab.GetReloadTime(self) ~= 0 then
		return
	end

	self:SetHoldType("grenade")
	self:SendWeaponAnim(ACT_VM_PULLPIN)

	tab.SetRoll(self, roll)
	tab.SetThrowTime(self, CurTime() + self:SequenceDuration())
end

function SWEP:PrimaryAttack()
	local tab = self:GetTable()
	tab.PrimeThrow(self, tab, false)
end

function SWEP:SecondaryAttack()
	local tab = self:GetTable()
	tab.PrimeThrow(self, tab, true)
end

function SWEP:Throw()
	local ply = self:GetOwner()

	ply:SetAnimation(PLAYER_ATTACK1)
	self:SendWeaponAnim(ACT_VM_THROW)

	self:TakePrimaryAmmo(1)

	if SERVER then
		local dir = ply:GetAimVector()
		local ent = ents.Create(self.GrenadeClass)

		ent._m9kOwner = ply
		ent.DoNotDuplicate = true
		ent:SetOwner(ply)
		ent:SetAngles(dir:Angle())
		ent:SetPos(LocalToWorld(Vector(0, -5, 1), angle_zero, ply:M9K_GetShootPos(), dir:Angle()))
		ent:Spawn()

		dir.z = dir.z + 0.1
		dir:Normalize()

		local phys = ent:GetPhysicsObject()
		local vel, ang

		if self:GetRoll() then
			vel = 2000
			ang = Vector(200, math.random(-600, 600), 0)
		else
			vel = 5000
			ang = Vector(600, math.random(-1200, 1200), 0)
		end

		phys:SetVelocity(ply:GetVelocity())
		phys:ApplyForceCenter(dir * vel)
		phys:AddAngleVelocity(ang)
	end

	self:SetThrowTime(0)
	self:SetReloadTime(CurTime() + 0.7)
end

function SWEP:FinishReload(tab)
	self:SetHoldType("normal")
	tab.SetReloadTime(self, 0)

	if self:Ammo1() == 0 then
		if SERVER then
			local ply = self:GetOwner()

			timer.Simple(0, function()
				if self:IsValid() and ply:IsValid() then
					ply:StripWeapon(self:GetClass())
				end
			end)
		end
	else
		local next_fire = CurTime() + self:SequenceDuration()
		self:SendWeaponAnim(ACT_VM_DRAW)
		self:SetNextPrimaryFire(next_fire)
		self:SetNextSecondaryFire(next_fire)
	end
end

function SWEP:Think()
	if not GetPredictionPlayer():IsValid() then
		return
	end

	local tab = self:GetTable()
	local ply = self:GetOwner()
	local throw = tab.GetThrowTime(self)
	local reload = tab.GetReloadTime(self)
	local key = tab.GetRoll(self) and IN_ATTACK2 or IN_ATTACK

	if throw > 0 and throw <= CurTime() and not ply:KeyDown(key) then
		tab.Throw(self)
	end

	if reload > 0 and reload <= CurTime() then
		tab.FinishReload(self, tab)
	end
end

function SWEP:OnRemove()
	BaseClass.OnRemove(self)
end
