-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local MomentsCommonModule = require(Parent.MomentsCommon)
local _ = require(Parent.MomentsTypes)
local MakeMomentViewBeganFieldsModule = require(script.Parent.makeMomentViewBeganFields)
local Analytics = MomentsCommonModule.Analytics
local EventNames = Analytics.EventNames

return function(p1, p2, p3, p4)
	-- upvalues: Analytics (copy), MakeMomentViewBeganFieldsModule (copy), EventNames (copy)
	Analytics.reportMomentsViewBegan(p2)
	local MomentViewBeganFieldsModule = MakeMomentViewBeganFieldsModule(p1, p2, p3, p4)
	
	if MomentViewBeganFieldsModule ~= nil then
		Analytics.fireAnalyticsEvent(EventNames.MomentViewBegan, MomentViewBeganFieldsModule)
	end
end