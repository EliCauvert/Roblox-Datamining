-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local UniversalFeatureRestrictions = script:FindFirstAncestor("UniversalFeatureRestrictions")
local Parent = UniversalFeatureRestrictions.Parent
local _ = require(UniversalFeatureRestrictions.Common.AbuseVector)
local FeatureRestrictionDisplayDirectSignalModule = require(UniversalFeatureRestrictions.Signals.featureRestrictionDisplayDirectSignal)
local _ = require(Parent.ModerationCommon.Types)

return function(AbuseVector, ModerationDetail, Options)
	-- upvalues: FeatureRestrictionDisplayDirectSignalModule (copy)
	FeatureRestrictionDisplayDirectSignalModule:fire({
		abuseVector = AbuseVector,
		moderationDetail = ModerationDetail,
		options = Options
	})
end