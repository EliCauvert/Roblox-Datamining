-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local UseFaeFeatureAccessModule = require(script.useFaeFeatureAccess)
local v1 = require(script.createFaeFeatureAccessStore)()

return {
	getFaeFeatureAccessStore = function()
		-- upvalues: v1 (copy)
		return v1
	end,
	useFaeFeatureAccess = function()
		-- upvalues: UseFaeFeatureAccessModule (copy), v1 (copy)
		return UseFaeFeatureAccessModule(v1)
	end
}