-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local GetBuildUserHistoryStoreModule = require(BuildExperience.Stores.GetBuildUserHistoryStore)
local UseSignalStateFunction = SignalsReactModule.useSignalState

return function(p1)
	-- upvalues: GetBuildUserHistoryStoreModule (copy), ReactModule (copy), UseSignalStateFunction (copy)
	local p2 = p1 or GetBuildUserHistoryStoreModule()
	ReactModule.useEffect(function()
		-- upvalues: p2 (copy)
		p2.refresh()
	end, { p2 })
	
	return UseSignalStateFunction(p2.getIsNewBuildUser)
end