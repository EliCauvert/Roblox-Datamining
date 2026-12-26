-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local MomentsCommonModule = require(Parent.MomentsCommon)
local MomentsTypesModule = require(Parent.MomentsTypes)
local Analytics = MomentsCommonModule.Analytics
local MomentStatus = MomentsTypesModule.Enums.MomentStatus

return function(p1, p2)
	-- upvalues: MomentStatus (copy), Analytics (copy)
	if p1.status == MomentStatus.Deleted then
		Analytics.reportMomentsFeedItemFiltered("deleted", p2)
		
		return
	end
	if p1.isModerated == true then
		Analytics.reportMomentsFeedItemFiltered("moderated", p2)
	end
end