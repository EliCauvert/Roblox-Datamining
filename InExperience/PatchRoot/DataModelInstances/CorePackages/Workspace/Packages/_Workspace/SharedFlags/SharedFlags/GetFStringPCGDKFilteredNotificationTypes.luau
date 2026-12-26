-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

game:DefineFastString("PCGDKFilteredNotificationTypes", "ExperienceInvitation,SquadExperienceInvitation")

return function()
	local PCGDKFilteredNotificationTypesFastString: string = game:GetFastString("PCGDKFilteredNotificationTypes")
	
	if PCGDKFilteredNotificationTypesFastString == "" then
		return {}
	end
	local T = {}
	
	for _, Value in ipairs((string.split(PCGDKFilteredNotificationTypesFastString, ","))) do
		local SS = Value:match("^%s*(.-)%s*$")
		
		if SS ~= "" then
			T[SS] = true
		end
	end
	return T
end