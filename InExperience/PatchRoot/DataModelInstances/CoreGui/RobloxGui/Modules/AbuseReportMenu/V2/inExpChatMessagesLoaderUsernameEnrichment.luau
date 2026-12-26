-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local CorePackages = game:GetService("CorePackages")
local PromiseModule = require(CorePackages.Packages.Promise)
local UserProfileStore = require(CorePackages.Workspace.Packages.UserProfiles).Stores.UserProfileStore

local function collectUserIdsMissingUsername(List)
	local T = {}
	local UserIds = {}
	
	for _, Value in List do
		for _, Item in Value.items do
			local Meta = Item.meta
			local UserId = Meta and Meta.userId
			local Username = Meta and Meta.username
			
			if UserId and UserId ~= "0" and (not Username or Username == "") and not T[UserId] then
				T[UserId] = true
				table.insert(UserIds, UserId)
			end
		end
	end
	return UserIds
end

local function enrichGroupsWithProfileUsernames(List, List1)
	local Usernames = {}
	
	for _, Value in List1 do
		local Username = Value.names.getUsername(false)
		
		if Username and #Username > 0 then
			Usernames[Value.userId] = Username
		end
	end
	for _, Value in List do
		for _, Item in Value.items do
			local Meta = Item.meta
			
			if Meta and (not Meta.username or Meta.username == "") then
				local Username = Usernames[Meta.userId]
				
				if Username then
					Meta.username = Username
				end
			end
		end
	end
end

return {
	collectUserIdsMissingUsername = collectUserIdsMissingUsername,
	enrichGroupsWithProfileUsernames = enrichGroupsWithProfileUsernames,
	enrichMissingUsernames = function(p1)
		-- upvalues: collectUserIdsMissingUsername (copy), PromiseModule (copy), UserProfileStore (copy), enrichGroupsWithProfileUsernames (copy)
		local CollectUserIdsMissingUsernameResult = collectUserIdsMissingUsername(p1)
		
		if #CollectUserIdsMissingUsernameResult == 0 then
			return PromiseModule.resolve(p1)
		else
			return PromiseModule.new(function(Callback)
				-- upvalues: UserProfileStore (upval), CollectUserIdsMissingUsernameResult (copy), enrichGroupsWithProfileUsernames (upval), p1 (copy)
				UserProfileStore.get().fetchNamesByUserIds(CollectUserIdsMissingUsernameResult, function(p2)
					-- upvalues: enrichGroupsWithProfileUsernames (upval), p1 (upval), Callback (copy)
					if p2.status == "success" and p2.data then
						enrichGroupsWithProfileUsernames(p1, p2.data)
						Callback(p1)
						
						return
					end
					if p2.status == "failed" then
						Callback(p1)
					end
				end)
			end)
		end
	end
}