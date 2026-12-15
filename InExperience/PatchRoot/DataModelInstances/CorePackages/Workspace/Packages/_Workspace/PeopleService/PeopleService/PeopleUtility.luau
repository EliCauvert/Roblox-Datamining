local Players = game:GetService("Players")
local Parent = script.Parent.Parent
local UserProfilesModule = require(Parent.UserProfiles)
local FFlagUserProfilePlatformProfile = require(Parent.SharedFlags).FFlagUserProfilePlatformProfile
local _, Result = pcall(function()
	return game:GetService("PlatformFriendsService")
end)
local UserProfileStore = UserProfilesModule.Stores.UserProfileStore

local function comparePeople(A, B): boolean
	-- upvalues: Players (copy)
	local LocalPlayer = Players.LocalPlayer
	local Lowered = A.Name:lower()
	local Lowered1 = B.Name:lower()
	
	if A == LocalPlayer then
		Lowered = " "
	end
	if B == LocalPlayer then
		Lowered1 = " "
	end
	return Lowered < Lowered1
end

return {
	getInExperienceCombinedName = function(p1)
		-- upvalues: UserProfileStore (copy)
		local GetInExperienceCombinedNames = {}
		
		for i, entry in UserProfileStore.get().fetchNamesByUserIds(p1)(false).data do
			GetInExperienceCombinedNames[p1[i]] = entry.names.getInExperienceCombinedName
		end
		return GetInExperienceCombinedNames
	end,
	getPlatformData = function(p2)
		-- upvalues: UserProfileStore (copy), FFlagUserProfilePlatformProfile (copy)
		local t = {}
		
		for i, entry in UserProfileStore.get().fetchNamesByUserIds(p2, nil, FFlagUserProfilePlatformProfile)(false).data do
			t[p2[i]] = {
				platformName = entry.names.getPlatformName,
				platformProfileId = entry.getPlatformProfileId
			}
		end
		return t
	end,
	canShowPlatformProfile = function(p3): boolean
		-- upvalues: Result (copy)
		return game:GetEngineFeature("PlatformFriendsService") and (game:GetEngineFeature("PlatformFriendsProfile") and (Result and (Result:IsProfileEnabled() and (p3 and p3 ~= ""))))
	end,
	showPlatformProfile = function(PlatformUserId)
		-- upvalues: Result (copy)
		if game:GetEngineFeature("PlatformFriendsService") and (game:GetEngineFeature("PlatformFriendsProfile") and (Result and (Result:IsProfileEnabled() and (PlatformUserId and PlatformUserId ~= "")))) then
			Result:ShowProfile(PlatformUserId)
		end
	end,
	comparePeople = comparePeople,
	sortPeople = function(List)
		-- upvalues: comparePeople (copy)
		table.sort(List, comparePeople)
		
		return List
	end,
	showPersonButtons = function(LocalPlayer, p3: number): boolean
		-- upvalues: Players (copy)
		local LocalPlayer1 = Players.LocalPlayer
		
		return LocalPlayer ~= nil and (LocalPlayer1 ~= nil and (LocalPlayer ~= LocalPlayer1 and (p3 > 0 and LocalPlayer1.UserId > 0)))
	end
}