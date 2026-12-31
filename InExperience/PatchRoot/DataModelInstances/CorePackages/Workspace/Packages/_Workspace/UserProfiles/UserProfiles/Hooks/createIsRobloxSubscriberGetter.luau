local UserProfiles = script:FindFirstAncestor("UserProfiles")
local UserProfileStoreModule = require(UserProfiles.Stores.UserProfileStore)
local CreateComputedFunction = require(UserProfiles.Parent.Signals).createComputed

return function(p1)
	-- upvalues: CreateComputedFunction (copy), UserProfileStoreModule (copy)
	if p1 == nil or p1 == "" then
		return CreateComputedFunction(function(): boolean
			return false
		end)
	else
		local NamesByUserIds = UserProfileStoreModule.get().fetchNamesByUserIds({ p1 })
		
		return CreateComputedFunction(function(p2)
			-- upvalues: NamesByUserIds (copy)
			local Success, Result = pcall(NamesByUserIds, p2)
			
			if Success and Result.status == "success" and #Result.data > 0 then
				local Entry = Result.data[1]
				
				if Entry.getHasRobloxSubscription ~= nil then
					return Entry.getHasRobloxSubscription(p2)
				end
			end
			return false
		end)
	end
end