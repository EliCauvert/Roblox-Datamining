-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local PremiumFeaturesUrlModule = require(script.Parent.Parent.PREMIUM_FEATURES_URL)

return function(p1)
	-- upvalues: PremiumFeaturesUrlModule (copy)
	return p1.roduxNetworking.GET({ Name = "GetUserPremiumMembershipStatus" }, function(Callback, p2)
		-- upvalues: PremiumFeaturesUrlModule (upval)
		return Callback(PremiumFeaturesUrlModule):path("v1"):path("users"):id(p2):path("validate-membership")
	end)
end