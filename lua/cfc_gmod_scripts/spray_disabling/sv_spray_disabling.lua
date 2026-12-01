local allowUploadCvar = GetConVar( "sv_allowupload" )

hook.Add( "PlayerSpray", "cfc_telegraph_spray_block", function( sprayer )
    if allowUploadCvar:GetBool() then return end -- uploads allowed? sprays allowed

    sprayer:PrintMessage( HUD_PRINTTALK, "Sprays are disabled." ) -- tell client what's up
    return false -- and block the sound
end )
