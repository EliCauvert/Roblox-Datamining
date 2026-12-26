-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local UseLocalizationFunction = require(MomentsCreation.Parent.Localization).Hooks.useLocalization
local CreationFlowStringsModule = require(MomentsCreation.creationFlowStrings)

return function()
	-- upvalues: UseLocalizationFunction (copy), CreationFlowStringsModule (copy)
	return UseLocalizationFunction(CreationFlowStringsModule)
end