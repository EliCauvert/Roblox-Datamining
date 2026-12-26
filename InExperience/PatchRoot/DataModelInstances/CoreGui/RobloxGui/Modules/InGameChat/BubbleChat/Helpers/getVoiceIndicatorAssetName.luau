-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local GetFFlagEnableShimmeringIconLegacyChatServiceModule = require(game:GetService("CoreGui").RobloxGui.Modules.Flags.getFFlagEnableShimmeringIconLegacyChatService)

return function(p1, Scale: number, Text): string
	-- upvalues: GetFFlagEnableShimmeringIconLegacyChatServiceModule (copy)
	return if GetFFlagEnableShimmeringIconLegacyChatServiceModule() and p1 == "Connecting" then "icons/controls/voice/" .. Text .. "_0_dark" elseif p1 == "Muted" or p1 == "LOCAL_MUTED" then "icons/controls/voice/" .. Text .. "_off_light" elseif p1 == "Inactive" or p1 == "Connecting" then "icons/controls/voice/" .. Text .. "_0_light" elseif p1 == "Talking" then "icons/controls/voice/" .. Text .. "_" .. tostring(math.floor(Scale * 5 + 0.5) * 20) .. "_light" else "icons/controls/voice/" .. Text .. "_error_light"
end