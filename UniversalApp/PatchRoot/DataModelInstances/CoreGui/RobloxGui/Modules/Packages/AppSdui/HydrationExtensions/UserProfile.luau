local Parent = script:FindFirstAncestor("AppSdui").Parent
local DataStatus = require(Parent.Data.DataStatus).DataStatus

return {
	resolveField = function(Entry, p1, p2)
		-- upvalues: Parent (copy), DataStatus (copy)
		if tonumber(p1) == nil then
			return nil, nil
		end
		local GetResult = require(Parent.Users.Generated.DataStores.UserProfilesDataStore).get()
		local GetResult1, GetResult2 = GetResult.get(p1)
		
		if GetResult2 then
			GetResult.getNamesByUserIds({ p1 }, p2)
		end
		local StatusResult = GetResult1.status(p2)
		local DataResult = GetResult1.data(p2)
		
		if DataResult == nil or #Entry ~= 2 then
			return nil, StatusResult
		end
		local Entry1 = Entry[2]
		
		if Entry1 == "combinedName" or Entry1 == "username" then
			local CombinedName = if Entry1 == "combinedName" then DataResult.combinedName else DataResult.username
			
			if CombinedName == nil and (StatusResult ~= DataStatus.Failed and not GetResult.isFetched(p1)) then
				return CombinedName, DataStatus.NotReady
			else
				return CombinedName, StatusResult
			end
		elseif Entry1 == "isVerified" then
			return DataResult.isVerified, StatusResult
		elseif Entry1 == "hasRobloxSubscription" then
			return DataResult.hasRobloxSubscription, StatusResult
		else
			return nil, StatusResult
		end
	end
}