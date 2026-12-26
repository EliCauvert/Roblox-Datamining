-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local UGCValidationService = game:GetService("UGCValidationService")
local Set = { MeshId = true, CageMeshId = true, ReferenceMeshId = true }
local Set1 = {
	TextureId = true,
	ColorMap = true,
	MetalnessMap = true,
	NormalMap = true,
	RoughnessMap = true,
	EmissiveMask = true
}

return function(Object)
	-- upvalues: Set (copy), UGCValidationService (copy), Set1 (copy)
	local EditableMeshFromBinaryStringRobloxOnlies = {}
	local EditableImageFromBinaryStringRobloxOnlies = {}
	local Descendants = Object:GetDescendants()
	table.insert(Descendants, Object)
	
	for _, BinaryStringValue in Descendants do
		if BinaryStringValue:IsA("BinaryStringValue") and Set[BinaryStringValue.Name] then
			EditableMeshFromBinaryStringRobloxOnlies[BinaryStringValue.Parent[BinaryStringValue.Name]] = UGCValidationService:CreateEditableMeshFromBinaryStringRobloxOnly(BinaryStringValue)
		elseif BinaryStringValue:IsA("BinaryStringValue") and Set1[BinaryStringValue.Name] then
			EditableImageFromBinaryStringRobloxOnlies[BinaryStringValue.Parent[BinaryStringValue.Name]] = UGCValidationService:CreateEditableImageFromBinaryStringRobloxOnly(BinaryStringValue)
		end
	end
	return EditableMeshFromBinaryStringRobloxOnlies, EditableImageFromBinaryStringRobloxOnlies
end