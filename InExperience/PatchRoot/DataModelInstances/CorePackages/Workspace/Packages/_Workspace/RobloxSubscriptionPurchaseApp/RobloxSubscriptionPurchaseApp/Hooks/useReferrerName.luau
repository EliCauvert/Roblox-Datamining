-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local UserProfilesModule = require(Parent.UserProfiles)

return function(p1)
	-- upvalues: ReactModule (copy), UserProfilesModule (copy), SignalsModule (copy), SignalsReactModule (copy)
	local Enabled: boolean = p1 ~= nil and p1 ~= 0
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Enabled (copy), p1 (copy), UserProfilesModule (upval)
		if Enabled and p1 then
			return UserProfilesModule.Stores.UserProfileStore.get().fetchNamesByUserIds({ (tostring(p1)) })
		else
			return nil
		end
	end, { Enabled, p1 })
	
	return SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: UseMemoResult (copy), SignalsModule (upval)
		return if UseMemoResult then SignalsModule.createComputed(function(p2)
			-- upvalues: UseMemoResult (upval)
			local UseMemoResultResult = UseMemoResult(p2)
			
			if UseMemoResultResult and UseMemoResultResult.status == "success" and UseMemoResultResult.data and #UseMemoResultResult.data ~= 0 then
				local Entry = UseMemoResultResult.data[1]
				local Names = Entry and Entry.names
				
				return if Names then Names.getDisplayName(p2) or (Names.getUsername(p2) or "") else nil
			else
				return nil
			end
		end) else function(_)
			return nil
		end
	end, { UseMemoResult })))
end