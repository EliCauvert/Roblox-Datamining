-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local _ = require(AvatarExperienceAnalytics.Parent.UnifiedEventEnums)
local UnifiedEventLogConstantsModule = require(AvatarExperienceAnalytics.UnifiedEventLogConstants)

return function(Frames, Frame, p1, p2)
	-- upvalues: UnifiedEventLogConstantsModule (copy)
	if p1 == nil then
		return nil
	end
	local Text = UnifiedEventLogConstantsModule.ATTRIBUTE_PREFIX .. "itemId"
	local Text1 = UnifiedEventLogConstantsModule.ATTRIBUTE_PREFIX .. "itemType"
	local v1 = nil
	
	for _, Frame1 in Frames do
		if Frame1 ~= Frame and tostring(Frame1:GetAttribute(Text)) == tostring(p1) and tostring(Frame1:GetAttribute(Text1)) == tostring(p2) then
			local IsAttribute = Frame1:GetAttribute(UnifiedEventLogConstantsModule.SKIP_IMPRESSION_DETECTION) == true
			local IsYAbove: boolean = Frame1:IsA("GuiObject") and (Frame1.AbsoluteSize.X > 0 and Frame1.AbsoluteSize.Y > 0)
			
			if IsAttribute and IsYAbove then
				return Frame1
			elseif v1 == nil then
				v1 = Frame1
			end
		end
	end
	return v1
end