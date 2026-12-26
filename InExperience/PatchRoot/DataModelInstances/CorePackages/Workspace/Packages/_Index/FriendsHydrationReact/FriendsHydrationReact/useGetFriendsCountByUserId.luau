-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("FriendsHydrationReact").Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local SignalsModule = require(Parent.Signals)
local DataHydrationModule = require(Parent.DataHydration)
local GetResult = DataHydrationModule.Friends.FriendsStore.get()
local DataStatus = DataHydrationModule.DataStatus

return function(p1, p2)
	-- upvalues: ReactModule (copy), GetResult (copy), SignalsModule (copy), DataStatus (copy), SignalsReactModule (copy)
	local Text: string = if p1 then tostring(p1) else ""
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Text (copy), GetResult (upval), p2 (copy)
		if Text == "" then
			return nil
		else
			return GetResult.GetFriendsCountByUserId(Text, p2)
		end
	end, { Text, p2 })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), UseMemoResult (copy)
		return SignalsModule.createComputed(function(p3)
			-- upvalues: UseMemoResult (upval)
			return if UseMemoResult then UseMemoResult.data(p3) else nil
		end)
	end, { UseMemoResult })
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), UseMemoResult (copy), DataStatus (upval)
		return SignalsModule.createComputed(function(p3)
			-- upvalues: UseMemoResult (upval), DataStatus (upval)
			return if UseMemoResult then UseMemoResult.status(p3) else DataStatus.NotReady
		end)
	end, { UseMemoResult })
	
	return SignalsReactModule.useSignalState(UseMemoResult1), (SignalsReactModule.useSignalState(UseMemoResult2))
end