local PLAYER = FindMetaTable("Player")
local PLAYER_GetShootPos = PLAYER.GetShootPos
local MASK = bit.bor(IN_ATTACK, IN_ATTACK2, IN_RELOAD)

function PLAYER:M9K_GetShootPos()
    return self.M9K_RealShootpos or PLAYER_GetShootPos(self)
end

hook.Add( "SetupMove", "M9K_ShootPosPredFix", function(ply, mv, cmd)
    if cmd:KeyDown(MASK) then
        ply.M9K_RealShootpos = PLAYER_GetShootPos(ply)
    end
end )
