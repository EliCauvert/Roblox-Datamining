-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local UniversalAppGetPolicyModule = require(script.Parent.UniversalAppGetPolicy)
local AppFeaturePoliciesModule = require(script.Parent.AppFeaturePolicies)

return function()
	-- upvalues: UniversalAppGetPolicyModule (copy), AppFeaturePoliciesModule (copy)
	return AppFeaturePoliciesModule(UniversalAppGetPolicyModule.read() or {})
end