-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local PolicyProviderModule = require(game:GetService("CorePackages").Packages.PolicyProvider)
local WithGetPolicyImplementationResult = PolicyProviderModule.withGetPolicyImplementation((PolicyProviderModule.GetPolicyImplementations.MemStorageService("app-policy")))

function WithGetPolicyImplementationResult.Mapper(p1)
	return {
		getCustomOutfitNames = function()
			-- upvalues: p1 (copy)
			return p1.CustomCostumeNames == nil or p1.CustomCostumeNames
		end
	}
end

return WithGetPolicyImplementationResult