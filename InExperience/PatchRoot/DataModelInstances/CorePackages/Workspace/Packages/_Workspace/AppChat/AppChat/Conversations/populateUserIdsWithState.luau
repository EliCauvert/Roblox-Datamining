-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local PopulateListFromIdsFunction = require(AppChat.SocialLibraries).populate.populateListFromIds
local GetDeepValueModule = require(AppChat.Utils.getDeepValue)

return function(p1, p2)
	-- upvalues: GetDeepValueModule (copy), PopulateListFromIdsFunction (copy)
	return PopulateListFromIdsFunction(p2, GetDeepValueModule(p1, "Users") or {})
end