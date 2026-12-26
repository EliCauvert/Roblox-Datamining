-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script.Parent.Parent
local _ = require(Parent.util.Types)
local ConstantsModule = require(Parent.Constants)
local R15plusUtilsModule = require(Parent.util.R15plusUtils)
local GetFFlagUGCValidationEnforceHRDUploadModule = require(Parent.flags.getFFlagUGCValidationEnforceHRDUpload)
local Config = { LeftHand = "LeftHand", RightHand = "RightHand" }

return function(p1, Text, _)
	-- upvalues: ConstantsModule (copy), R15plusUtilsModule (copy), GetFFlagUGCValidationEnforceHRDUploadModule (copy), Config (copy)
	local SubPart = ConstantsModule.ASSET_TYPE_INFO[p1].subParts[Text]
	local Data = {
		ClassName = "MeshPart",
		Name = { Text },
		_children = {
			{
				ClassName = "StringValue",
				Name = { "AvatarPartScaleType" }
			},
			{
				ClassName = "WrapTarget",
				Name = { Text, Text .. "WrapTarget", "WrapTarget" }
			},
			{
				ClassName = "SurfaceAppearance",
				_optional = true,
				Name = { "SurfaceAppearance" }
			}
		}
	}
	table.insert(Data._children, {
		ClassName = "Attachment",
		Name = { SubPart.rigAttachmentToParent.name }
	})
	
	for OtherAttachment in pairs(SubPart.otherAttachments) do
		table.insert(Data._children, { ClassName = "Attachment", Name = { OtherAttachment } })
	end
	if R15plusUtilsModule.checkFlagEnabledForAllowHrd() then
		table.insert(Data._children, {
			ClassName = "HumanoidRigDescription",
			Name = { "HumanoidRigDescription" },
			_optional = not GetFFlagUGCValidationEnforceHRDUploadModule()
		})
		
		if Config[Text] ~= nil then
			table.insert(Data._children, {
				ClassName = "DigitsRigDescription",
				_optional = true,
				Name = { "DigitsRigDescription", `{Config[Text]}Description` }
			})
		end
		local AvatarBoneSchema = R15plusUtilsModule.getAvatarBoneSchema(Text)
		local AttachmentNameWhitelistOfClassInSchema = R15plusUtilsModule.getNameWhitelistOfClassInSchema(AvatarBoneSchema, "Attachment")
		
		for i, Attachment in Data._children do
			if Attachment.ClassName == "Attachment" and AttachmentNameWhitelistOfClassInSchema[Attachment.Name[1]] then
				Attachment._optional = true
			end
			if string.find(Attachment.Name[1], "ShoulderRigAttachment") then
				if Attachment._children == nil then
					Attachment._children = {}
				end
				table.insert(Attachment._children, {
					ClassName = "Attachment",
					_optional = true,
					Name = { R15plusUtilsModule.JointRotationName }
				})
			end
		end
		for i, Value in R15plusUtilsModule.getNameWhitelistOfClassInSchema(AvatarBoneSchema, "Bone") do
			if Value then
				table.insert(Data._children, {
					ClassName = "Bone",
					_optional = true,
					_ignoreDescendants = true,
					Name = { i }
				})
			end
		end
	end
	return Data
end