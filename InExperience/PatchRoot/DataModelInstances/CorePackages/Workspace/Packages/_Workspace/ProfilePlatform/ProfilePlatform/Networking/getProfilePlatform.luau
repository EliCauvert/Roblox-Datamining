-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local MyRoduxNetworkingModule = require(ProfilePlatform.Networking.myRoduxNetworking)
local Parent = ProfilePlatform.Parent
local HttpModule = require(Parent.Http)
local _ = require(ProfilePlatform.Common.Enums)
local FFlagProfilePlatformEnableLazyLoadingComponentsModule = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableLazyLoadingComponents)
local _ = require(Parent.SocialCommon)
local _ = require(ProfilePlatform.Types.Component)

return MyRoduxNetworkingModule.POST("GetProfile", function(Callback, p1)
	-- upvalues: HttpModule (copy), FFlagProfilePlatformEnableLazyLoadingComponentsModule (copy)
	return Callback(HttpModule.Url.APIS_URL .. "profile-platform-api"):path("v1"):path("profiles"):path("get"):body({
		profileType = p1.profileType,
		profileId = p1.profileId,
		components = p1.components,
		includeComponentOrdering = p1.includeComponentOrdering,
		onlyEssentialComponents = if FFlagProfilePlatformEnableLazyLoadingComponentsModule then p1.onlyEssentialComponents else nil
	})
end)