-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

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
		
		for i, Entry in UserProfileStore.get().fetchNamesByUserIds(p1)(false).data do
			GetInExperienceCombinedNames[p1[i]] = Entry.names.getInExperienceCombinedName
		end
		return GetInExperienceCombinedNames
	end,
	getPlatformData = function(p2)
		-- upvalues: UserProfileStore (copy), FFlagUserProfilePlatformProfile (copy)
		local T = {}
		
		for i, Entry in UserProfileStore.get().fetchNamesByUserIds(p2, nil, FFlagUserProfilePlatformProfile)(false).data do
			T[p2[i]] = {
				platformName = Entry.names.getPlatformName,
				platformProfileId = Entry.getPlatformProfileId
			}
		end
		return T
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
	showPersonButtons = function(LocalPlayer, A: number): boolean
		-- upvalues: Players (copy)
		local LocalPlayer1 = Players.LocalPlayer
		
		return LocalPlayer ~= nil and (LocalPlayer1 ~= nil and (LocalPlayer ~= LocalPlayer1 and (A > 0 and LocalPlayer1.UserId > 0)))
	end
}