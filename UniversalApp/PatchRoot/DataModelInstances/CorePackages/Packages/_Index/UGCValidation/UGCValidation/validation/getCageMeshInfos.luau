-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script.Parent.Parent
local _ = require(Parent.util.Types)
local AnalyticsModule = require(Parent.Analytics)
local GetEditableMeshFromContextModule = require(Parent.util.getEditableMeshFromContext)
local List = { "InnerCage", "OuterCage" }
local FieldNames = { "ReferenceMeshId", "CageMeshId" }
local List1 = {
	AnalyticsModule.ErrorType.validateLayeredClothingAccessory_NoInnerCageId,
	AnalyticsModule.ErrorType.validateLayeredClothingAccessory_NoOuterCageId
}

return function(Object, p1)
	-- upvalues: FieldNames (copy), List (copy), AnalyticsModule (copy), List1 (copy), GetEditableMeshFromContextModule (copy)
	local WrapLayer = Object:FindFirstChild("Handle"):FindFirstChildOfClass("WrapLayer")
	local List2 = {}
	local List3 = {}
	
	if not WrapLayer then
		return false, { "Missing wraplayer" }, nil
	end
	local List4 = { WrapLayer.ReferenceMeshId, WrapLayer.CageMeshId }
	
	for i, FieldName in FieldNames do
		local Data = {
			fullName = string.format("%s %s", WrapLayer:GetFullName(), List[i]),
			fieldName = FieldName,
			contentId = List4[i],
			context = Object.Name
		}
		
		if not (if Data.contentId == "" then p1.allowEditableInstances else Data.contentId ~= nil or p1.allowEditableInstances) then
			AnalyticsModule.reportFailure(List1[i], nil, p1)
			table.insert(List3, string.format("Missing %s (i.e. invalid %s) on layered clothing accessory '%s'. Make sure you are using a valid meshId and try again.\n", List[i], FieldName, Object.Name))
			continue
		end
		local EditableMeshFromContextModule, EditableMeshFromContextModule2 = GetEditableMeshFromContextModule(WrapLayer, FieldName, p1)
		
		if EditableMeshFromContextModule then
			Data.editableMesh = EditableMeshFromContextModule2
			table.insert(List2, Data)
		else
			table.insert(List3, string.format("Failed to %s for layered clothing accessory '%s'. Make sure mesh exists and try again.", List[i], Object.Name))
		end
	end
	if #List3 > 0 then
		return false, List3, nil
	else
		return true, nil, List2
	end
end