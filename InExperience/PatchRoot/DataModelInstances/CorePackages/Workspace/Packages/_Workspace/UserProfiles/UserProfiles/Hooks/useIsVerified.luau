-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local UserProfiles = script:FindFirstAncestor("UserProfiles")
local Parent = UserProfiles.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local FFlagEnableVerifiedBadgeStore = require(Parent.SharedFlags).FFlagEnableVerifiedBadgeStore
local UserProfileStoreModule = require(UserProfiles.Stores.UserProfileStore)
local CreateComputedFunction = SignalsModule.createComputed

local function createIsVerifiedGetter(p1)
	-- upvalues: FFlagEnableVerifiedBadgeStore (copy), CreateComputedFunction (copy), UserProfileStoreModule (copy)
	if FFlagEnableVerifiedBadgeStore and p1 ~= nil and p1 ~= "" then
		local NamesByUserIds = UserProfileStoreModule.get().fetchNamesByUserIds({ p1 })
		
		return CreateComputedFunction(function(p2)
			-- upvalues: NamesByUserIds (copy)
			local Success, Result = pcall(NamesByUserIds, p2)
			
			if Success and Result.status == "success" and #Result.data > 0 then
				local Entry = Result.data[1]
				
				if Entry.getIsVerified ~= nil then
					return Entry.getIsVerified(p2)
				end
			end
			return false
		end)
	else
		return CreateComputedFunction(function(): boolean
			return false
		end)
	end
end

return function(p1)
	-- upvalues: ReactModule (copy), createIsVerifiedGetter (copy), UseSignalStateFunction (copy)
	return UseSignalStateFunction((ReactModule.useMemo(function()
		-- upvalues: createIsVerifiedGetter (upval), p1 (copy)
		return createIsVerifiedGetter(p1)
	end, { p1 })))
end