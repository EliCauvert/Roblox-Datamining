-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local UniversalFeatureRestrictions = script:FindFirstAncestor("UniversalFeatureRestrictions")
local FeatureRestrictionDisplaySignalModule = require(UniversalFeatureRestrictions.Signals.featureRestrictionDisplaySignal)
local _ = require(UniversalFeatureRestrictions.Common.AbuseVector)

return function(AbuseVector, Options)
	-- upvalues: FeatureRestrictionDisplaySignalModule (copy)
	FeatureRestrictionDisplaySignalModule:fire({ abuseVector = AbuseVector, options = Options })
end