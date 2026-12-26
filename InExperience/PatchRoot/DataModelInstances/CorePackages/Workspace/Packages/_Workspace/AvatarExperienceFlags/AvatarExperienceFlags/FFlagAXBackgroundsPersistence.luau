-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local FFlagAXBackgroundsCustomizeHydrationModule = require(script.Parent.FFlagAXBackgroundsCustomizeHydration)
local AXBackgroundsPersistence = game:DefineFastFlag("AXBackgroundsPersistence", false)
local Success = pcall(function()
	local _ = Enum.AvatarAssetType.AvatarBackground
	local _ = game:GetService("AvatarEditorService").PromptApplyProfileConfigurationCompleted
	assert(typeof(game:GetService("Players").GetProfileConfigurationFromUserIdAsync) == "function", "GetProfileConfigurationFromUserIdAsync is unavailable")
end)

return require(script.Parent.FFlagAXBackgroundsRoot) and (FFlagAXBackgroundsCustomizeHydrationModule and (AXBackgroundsPersistence and Success))