-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("FriendsHydrationReact").Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local GetResult = require(Parent.DataHydration).Friends.FriendsStore.get()

return function()
	-- upvalues: ReactModule (copy), GetResult (copy), SignalsReactModule (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: GetResult (upval)
		return GetResult.GetAllFriends()
	end, {})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: GetResult (upval)
		return GetResult.GetAllFriendsStatus()
	end, {})
	
	return SignalsReactModule.useSignalState(UseMemoResult), SignalsReactModule.useSignalState(UseMemoResult1), (ReactModule.useCallback(function()
		-- upvalues: GetResult (upval)
		GetResult.FetchMoreFriends()
	end, {}))
end