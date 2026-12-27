local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local GetBuildUserHistoryStoreModule = require(BuildExperience.Stores.GetBuildUserHistoryStore)
local UseSignalStateFunction = SignalsReactModule.useSignalState

return function(p1)
	-- upvalues: GetBuildUserHistoryStoreModule (copy), ReactModule (copy), UseSignalStateFunction (copy)
	local P0 = p1 or GetBuildUserHistoryStoreModule()
	ReactModule.useEffect(function()
		-- upvalues: P0 (copy)
		P0.refresh()
	end, { P0 })
	
	return UseSignalStateFunction(P0.getIsNewBuildUser)
end