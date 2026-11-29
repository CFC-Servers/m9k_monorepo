local PLAYER = FindMetaTable("Player")
local PLAYER_GetShootPos = PLAYER.GetShootPos

function PLAYER:M9K_GetShootPos()
    return self.M9K_RealShootpos or PLAYER_GetShootPos(self)
end

hook.Add( "SetupMove", "M9K_ShootPosPredFix", function(ply, mv, cmd)
    if cmd:KeyDown(IN_ATTACK + IN_ATTACK2) then
        ply.M9K_RealShootpos = PLAYER_GetShootPos(ply)
    end
end )
