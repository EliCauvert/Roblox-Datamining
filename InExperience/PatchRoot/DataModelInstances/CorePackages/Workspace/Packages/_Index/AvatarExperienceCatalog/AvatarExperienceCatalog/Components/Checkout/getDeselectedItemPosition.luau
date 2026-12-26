-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local UnifiedEventLogConstants = require(script:FindFirstAncestor("AvatarExperienceCatalog").Parent.AvatarExperienceAnalytics).UnifiedEventLogConstants

local function numberAttribute(p1, FieldElementSizeHeight) --[[ Line: 16 | Recovered 5 calls inlined by the compiler ]]
	-- upvalues: UnifiedEventLogConstants (copy)
	local v1 = p1[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. FieldElementSizeHeight]
	
	return if type(v1) == "number" then v1 else nil
end

return function(List, p1, p2)
	-- upvalues: UnifiedEventLogConstants (copy), numberAttribute (copy)
	local AttributePrefix = UnifiedEventLogConstants.ATTRIBUTE_PREFIX
	local Text = AttributePrefix .. UnifiedEventLogConstants.FIELD_ITEM_ID
	local Text1 = AttributePrefix .. UnifiedEventLogConstants.FIELD_ITEM_TYPE
	
	for _, Value in List do
		if tostring(Value[Text]) == tostring(p1) and tostring(Value[Text1]) == tostring(p2) then
			local Entry = Value[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. UnifiedEventLogConstants.FIELD_GRID_POSITION_ROW]
			local NumberAttributeResult = numberAttribute(Value, UnifiedEventLogConstants.FIELD_GRID_POSITION_COLUMN)
			local NumberAttributeResult1 = numberAttribute(Value, UnifiedEventLogConstants.FIELD_ELEMENT_SIZE_HEIGHT)
			local NumberAttributeResult2 = numberAttribute(Value, UnifiedEventLogConstants.FIELD_ELEMENT_SIZE_WIDTH)
			local NumberAttributeResult3 = numberAttribute(Value, UnifiedEventLogConstants.FIELD_SCREEN_SIZE_HEIGHT)
			
			return {
				gridPositionRow = if type(Entry) == "number" then Entry else nil,
				gridPositionColumn = NumberAttributeResult,
				elementSizeHeight = NumberAttributeResult1,
				elementSizeWidth = NumberAttributeResult2,
				screenSizeHeight = NumberAttributeResult3,
				screenSizeWidth = numberAttribute(Value, UnifiedEventLogConstants.FIELD_SCREEN_SIZE_WIDTH)
			}
		end
	end
	return {}
end