-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Parent = script.Parent.Parent
local GetEngineFeatureEngineSplitHumanoidRigDescriptionInUploadModule = require(Parent.flags.getEngineFeatureEngineSplitHumanoidRigDescriptionInUpload)
local GetFFlagUGCValidationStripAccessoryHandleAttributesModule = require(Parent.flags.getFFlagUGCValidationStripAccessoryHandleAttributes)
local SplitHumanoidRigDescriptionForUploadModule = require(Parent.util.SplitHumanoidRigDescriptionForUpload)

return function(Object)
	-- upvalues: GetEngineFeatureEngineSplitHumanoidRigDescriptionInUploadModule (copy), SplitHumanoidRigDescriptionForUploadModule (copy), GetFFlagUGCValidationStripAccessoryHandleAttributesModule (copy)
	local ObjectClone = Object:Clone()
	
	if GetEngineFeatureEngineSplitHumanoidRigDescriptionInUploadModule() then
		SplitHumanoidRigDescriptionForUploadModule.fixUploadInstance(ObjectClone)
	end
	local Descendants = ObjectClone:GetDescendants()
	table.insert(Descendants, ObjectClone)
	
	for _, Descendant in Descendants do
		if Descendant.Parent ~= nil and (Descendant:IsA("Motor6D") or Descendant.Name == "OriginalSize" or Descendant.Name == "OriginalPosition" or Descendant:IsA("Weld") and Descendant.Name == "AccessoryWeld" or GetEngineFeatureEngineSplitHumanoidRigDescriptionInUploadModule() and (Descendant:IsA("Constraint") or Descendant:isA("NoCollisionConstraint"))) then
			Descendant:Destroy()
			continue
		end
		if Descendant:IsA("BasePart") then
			Descendant.Velocity = Vector3.new(0, 0, 0)
			Descendant.RotVelocity = Vector3.new(0, 0, 0)
		end
		local IsAccessory = if Descendant.Parent then Descendant.Parent:IsA("Accessory") else false
		
		if Descendant:IsA("MeshPart") and not IsAccessory and Descendant.TextureID == "" and not Descendant:FindFirstChildWhichIsA("SurfaceAppearance") then
			Instance.new("SurfaceAppearance").Parent = Descendant
		end
		if GetFFlagUGCValidationStripAccessoryHandleAttributesModule() and (Descendant:IsA("MeshPart") or Descendant:IsA("Part")) and (Descendant.Name == "Handle" and IsAccessory) then
			for Attribute in Descendant:GetAttributes() do
				Descendant:SetAttribute(Attribute, nil)
			end
		end
	end
	return ObjectClone
end