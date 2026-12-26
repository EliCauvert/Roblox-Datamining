-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("ApolloLocalState").Parent
local CryoModule = require(Parent.Cryo)
local FFlagUserProfilePlatformProfile = require(Parent.SharedFlags).FFlagUserProfilePlatformProfile
local FFlagUserProfileMergeCachedNames = require(Parent.SharedFlags).FFlagUserProfileMergeCachedNames
local MakeDefaultReadPolicyModule = require(script.Parent.utils.makeDefaultReadPolicy)

local function mergeNames(_, p1, p2)
	-- upvalues: CryoModule (copy)
	if p1 and p1.platformName ~= nil and p2 and p2.platformName == nil then
		return CryoModule.Dictionary.join(p2, { platformName = p1.platformName })
	else
		return p2
	end
end

local function mergeAllNames(_, p1, p2)
	-- upvalues: CryoModule (copy)
	if p1 and p2 then
		return CryoModule.Dictionary.join(p1, p2)
	else
		return p2
	end
end

return {
	fields = {
		platformProfileId = {
			read = if FFlagUserProfilePlatformProfile then nil else MakeDefaultReadPolicyModule("")
		},
		names = {
			merge = if FFlagUserProfileMergeCachedNames then mergeAllNames elseif FFlagUserProfilePlatformProfile then mergeNames else nil
		}
	}
}