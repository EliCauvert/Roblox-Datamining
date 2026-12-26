-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ProfileShareLinks = script:FindFirstAncestor("ProfileShareLinks")
local UseAppPolicyFunction = require(ProfileShareLinks.Parent.UniversalAppPolicy).useAppPolicy
local ProfileSharePolicyEnumModule = require(ProfileShareLinks.Enums.ProfileSharePolicyEnum)

return function()
	-- upvalues: UseAppPolicyFunction (copy), ProfileSharePolicyEnumModule (copy)
	return (UseAppPolicyFunction(function(p1)
		-- upvalues: ProfileSharePolicyEnumModule (upval)
		local ProfileShareLinkEnabled = p1.getProfileShareLinkEnabled()
		local ProfileCopyLinkEnabled = p1.getProfileCopyLinkEnabled()
		
		return if ProfileShareLinkEnabled then ProfileSharePolicyEnumModule.Share elseif ProfileCopyLinkEnabled then ProfileSharePolicyEnumModule.Copy else ProfileSharePolicyEnumModule.Disabled
	end))
end