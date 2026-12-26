-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("FriendsHydrationReact").Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local SignalsModule = require(Parent.Signals)
local GetResult = require(Parent.DataHydration).Friends.FriendsStore.get()

return function(p1)
	-- upvalues: ReactModule (copy), GetResult (copy), SignalsModule (copy), SignalsReactModule (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: GetResult (upval), p1 (copy)
		return GetResult.GetOnlineFriendsByUniverseId(p1)
	end, { p1 })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), UseMemoResult (copy)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: UseMemoResult (upval)
			return UseMemoResult(p2)
		end)
	end, { UseMemoResult })
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: GetResult (upval)
		return GetResult.GetOnlineFriendsStatus()
	end, {})
	
	return SignalsReactModule.useSignalState(UseMemoResult1), (SignalsReactModule.useSignalState(UseMemoResult2))
end