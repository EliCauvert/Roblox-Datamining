-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local UGCValidationService = game:GetService("UGCValidationService")
local _ = require(script.Parent.Parent.util.Types)

return function(AssetTypeEnum, List)
	-- upvalues: UGCValidationService (copy)
	local Data = {
		isServer = true,
		validateMeshPartAccessories = false,
		assetTypeEnum = AssetTypeEnum
	}
	local EditableMeshes = {}
	local EditableImages = {}
	
	for _, Value in List do
		for _, BinaryStringValue in Value:GetDescendants() do
			if BinaryStringValue:IsA("BinaryStringValue") then
				if BinaryStringValue.Name == "MeshId" or BinaryStringValue.Name == "CageMeshId" or BinaryStringValue.Name == "ReferenceMeshId" then
					if not EditableMeshes[BinaryStringValue.Parent] then
						EditableMeshes[BinaryStringValue.Parent] = {}
					end
					EditableMeshes[BinaryStringValue.Parent][BinaryStringValue.Name] = {
						created = true,
						instance = UGCValidationService:CreateEditableMeshFromBinaryStringRobloxOnly(BinaryStringValue)
					}
				else
					if not EditableImages[BinaryStringValue.Parent] then
						EditableImages[BinaryStringValue.Parent] = {}
					end
					EditableImages[BinaryStringValue.Parent][BinaryStringValue.Name] = {
						created = true,
						instance = UGCValidationService:CreateEditableImageFromBinaryStringRobloxOnly(BinaryStringValue)
					}
				end
			end
		end
	end
	Data.editableMeshes = EditableMeshes
	Data.editableImages = EditableImages
	
	return Data
end