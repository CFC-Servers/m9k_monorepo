hook.Add( "PopulateWeapons", "M9K_SubCategories", function( content, tree )
    -- Wait until the default PopulateWeapons hook has created the categories.
    timer.Simple( 0, function()
        if not IsValid( content ) or not IsValid( tree ) then return end

        local category = tree.Categories and tree.Categories.M9K
        if not IsValid( category ) then return end

        local subcategories = {}
        for _, weapon in pairs( list.Get( "Weapon" ) ) do
            if weapon.Spawnable and weapon.Category == "M9K" and weapon.SubCategory then
                subcategories[weapon.SubCategory] = true
            end
        end

        local subcategoryNames = {}
        for name in SortedPairs( subcategories ) do
            if name ~= "Specialties" then
                table.insert( subcategoryNames, name )
            end
        end

        if subcategories.Specialties then
            table.insert( subcategoryNames, "Specialties" )
        end

        for _, name in ipairs( subcategoryNames ) do
            local icon = name == "Specialties" and "icon16/bomb.png" or "icon16/gun.png"
            local node = category:AddNode( name, icon )

            node.DoClick = function( self )
                if IsValid( self.PropPanel ) then
                    content:SwitchPanel( self.PropPanel )

                    return
                end

                local panel = vgui.Create( "ContentContainer", content )
                panel:SetVisible( false )
                panel:SetTriggerSpawnlistChange( false )
                self.PropPanel = panel

                local weapons = {}
                for class, weapon in pairs( list.Get( "Weapon" ) ) do
                    if weapon.Spawnable and weapon.Category == "M9K"
                        and weapon.SubCategory == name then
                        weapons[class] = weapon
                    end
                end

                for class, weapon in SortedPairsByMemberValue( weapons, "PrintName" ) do
                    spawnmenu.CreateContentIcon( "weapon", panel, {
                        nicename = weapon.PrintName or class,
                        spawnname = class,
                        material = weapon.IconOverride or ( "entities/" .. class .. ".png" ),
                        admin = weapon.AdminOnly
                    } )
                end

                content:SwitchPanel( panel )
            end
        end
    end )
end )
