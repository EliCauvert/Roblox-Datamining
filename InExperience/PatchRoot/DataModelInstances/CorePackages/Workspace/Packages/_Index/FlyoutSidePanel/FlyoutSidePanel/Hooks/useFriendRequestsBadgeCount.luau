-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local ReactModule = require(Parent.React)
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local FriendsRequestsStore = require(Parent.DataHydration.FriendsRequests).FriendsRequestsStore

return function(p1)
	-- upvalues: UseSelectorFunction (copy), ReactModule (copy), FriendsRequestsStore (copy), UseSignalStateFunction (copy)
	local UseSignalStateResult = UseSignalStateFunction(ReactModule.useMemo(function()
		-- upvalues: FriendsRequestsStore (upval)
		return (FriendsRequestsStore.get().getFriendsRequestCount({ skipFetch = true }))
	end, {
		(UseSelectorFunction(function(p2)
			return p2.LocalUserId
		end))
	}).data)
	
	return if UseSignalStateResult == nil then p1 else UseSignalStateResult
end