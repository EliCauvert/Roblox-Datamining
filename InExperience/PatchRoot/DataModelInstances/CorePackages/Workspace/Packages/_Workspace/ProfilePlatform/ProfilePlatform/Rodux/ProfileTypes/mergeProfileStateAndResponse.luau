-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local CryoModule = require(ProfilePlatform.Parent.Cryo)
local _ = require(ProfilePlatform.Common.Enums)
local _ = require(ProfilePlatform.Common.Types)
local GetDeepValueModule = require(ProfilePlatform.Utils.getDeepValue)
local FFlagProfilePlatformEnableLazyLoadingComponentsModule = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableLazyLoadingComponents)

return function(p1, p2, p3)
	-- upvalues: GetDeepValueModule (copy), FFlagProfilePlatformEnableLazyLoadingComponentsModule (copy), CryoModule (copy)
	local DeepValueModule = GetDeepValueModule(p1, `{p2.profileId}`) or {}
	local ComponentOrdering = if FFlagProfilePlatformEnableLazyLoadingComponentsModule and p2.onlyEssentialComponents then DeepValueModule.componentOrdering or p2.componentOrdering else p2.componentOrdering or DeepValueModule.componentOrdering
	local Components = DeepValueModule.components or {}
	local Nones = {}
	
	for _, Value in p3 or {} do
		Nones[Value] = CryoModule.None
	end
	return CryoModule.Dictionary.join(p1, {
		[p2.profileId] = {
			profileType = p2.profileType,
			profileId = p2.profileId,
			componentOrdering = ComponentOrdering,
			components = CryoModule.Dictionary.join(Components, p2.components, Nones)
		}
	})
end