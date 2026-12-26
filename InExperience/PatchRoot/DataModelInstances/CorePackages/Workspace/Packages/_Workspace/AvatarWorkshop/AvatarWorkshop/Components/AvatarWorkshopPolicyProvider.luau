-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local AvatarPolicies = require(Parent.AvatarPolicies).AvatarPolicies
local ReactModule = require(Parent.React)
local UniversalAppPolicyModule = require(Parent.UniversalAppPolicy)
local RoactAppPolicy = UniversalAppPolicyModule.RoactAppPolicy
local Policy = {
	UniversalAppPolicyModule.AppFeaturePolicies,
	AvatarPolicies
}

return function(p1)
	-- upvalues: ReactModule (copy), RoactAppPolicy (copy), Policy (copy)
	return ReactModule.createElement(RoactAppPolicy.Provider, { policy = Policy }, p1.children)
end