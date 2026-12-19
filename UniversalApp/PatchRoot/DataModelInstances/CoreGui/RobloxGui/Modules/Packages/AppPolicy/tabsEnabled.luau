local _ = script:FindFirstAncestor("AppPolicy").Parent
local MomentsFeatureListModule = require(script.Parent.momentsFeatureList)

return function(p1, p2, p3)
	-- upvalues: MomentsFeatureListModule (copy)
	local IsNotConsole: boolean = p2 ~= "VR" and p2 ~= "Console"
	local IsVR = p2 == "VR"
	local IsNotConsole1: boolean = if p3.FFlagMeTabRightOfPartyBottomNav then IsNotConsole else false
	local IsCanViewBuild: boolean = if p3.FFlagEnableBuildTabOverride then true elseif p3.FFlagAppNavMyStatsTab3 then p1.policy("CanViewBuild", false) == true else false
	local HasFoundIndex = table.find(MomentsFeatureListModule(p1, p3), "moments_access") ~= nil
	local HasFoundIndex1: boolean = if p3.FFlagArgoEnableMoments then if p3.FFlagDebugForceEnableMoments then true else HasFoundIndex else false
	
	return {
		home = true,
		moments = IsNotConsole and HasFoundIndex1,
		avatar = not IsVR and not IsNotConsole1,
		build = IsNotConsole and IsCanViewBuild,
		chat = p1.policy("CanSeeChatTab2", false) == true,
		avatarLast = IsNotConsole1,
		avatarApart = IsVR
	}
end