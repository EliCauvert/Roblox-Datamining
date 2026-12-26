-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local CreateNetworkingModule = require(script:FindFirstAncestor("ProgressLoading").createNetworking)
local BuildPlayerLocalizationChoiceUrlModule = require(script.Parent.buildPlayerLocalizationChoiceUrl)

return function(p1)
	-- upvalues: BuildPlayerLocalizationChoiceUrlModule (copy), CreateNetworkingModule (copy)
	return CreateNetworkingModule(BuildPlayerLocalizationChoiceUrlModule(p1), "GET")
end