-- https://steamcommunity.com/workshop/filedetails/?id=707343339
local className = "cw_extrema_ratio_official"

hook.Add( "InitPostEntity", "CFC_GmodScripts_ExtremaRatioFix", function()
    local weapon = weapons.Get( className )
    if not weapon then return end

    local drawClumpSpread = weapon.drawClumpSpread
    local stored = weapons.GetStored( className )

    stored.drawClumpSpread = function( self, ... )
        if not self.hudScaler then
            self.hudScaler = ScrH() / 1080
        end

        return drawClumpSpread( self, ... )
    end
end )
