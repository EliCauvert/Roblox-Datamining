-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local LocalizationStringsModule = require(script:FindFirstAncestor("BuildExperience").LocalizationStrings)
local ManageConfig = {
	execute_luau = "Feature.Build.Label.ToolCodeRunning",
	manage_developer_product = "Feature.Build.Label.ToolDeveloperProductRunning",
	manage_game_pass = "Feature.Build.Label.ToolGamePassRunning",
	manage_subscription = "Feature.Build.Label.ToolSubscriptionRunning",
	manage_monetization = "Feature.Build.Label.ToolMonetizationRunning"
}

return {
	getRunningKey = function(p1)
		-- upvalues: LocalizationStringsModule (copy), ManageConfig (copy)
		local InProgressChatToolActivityLocalizationKey = LocalizationStringsModule.getChatToolActivityLocalizationKey(p1, "in_progress")
		
		return if InProgressChatToolActivityLocalizationKey == nil or p1 == nil then InProgressChatToolActivityLocalizationKey else ManageConfig[p1] or InProgressChatToolActivityLocalizationKey
	end
}