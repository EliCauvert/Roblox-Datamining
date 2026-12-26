-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local UseAppPolicyFunction = require(script:FindFirstAncestor("EditProfile").Parent.UniversalAppPolicy).useAppPolicy

return function()
	-- upvalues: UseAppPolicyFunction (copy)
	return UseAppPolicyFunction(function(p1)
		return p1.getRealNamesInDisplayNamesEnabled()
	end)
end