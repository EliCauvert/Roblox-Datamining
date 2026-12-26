-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local AvatarCreationService = game:GetService("AvatarCreationService")
local Module = {
	rigAttachmentToParentMap = {
		Head = "NeckRigAttachment",
		UpperTorso = "WaistRigAttachment",
		LowerTorso = "RootRigAttachment",
		RightHand = "RightWristRigAttachment",
		RightLowerArm = "RightElbowRigAttachment",
		RightUpperArm = "RightShoulderRigAttachment",
		LeftHand = "LeftWristRigAttachment",
		LeftLowerArm = "LeftElbowRigAttachment",
		LeftUpperArm = "LeftShoulderRigAttachment",
		RightFoot = "RightAnkleRigAttachment",
		RightLowerLeg = "RightKneeRigAttachment",
		RightUpperLeg = "RightHipRigAttachment",
		LeftFoot = "LeftAnkleRigAttachment",
		LeftLowerLeg = "LeftKneeRigAttachment",
		LeftUpperLeg = "LeftHipRigAttachment"
	},
	getRules = function(p1)
		-- upvalues: AvatarCreationService (copy)
		if not p1.rules then
			p1.rules = AvatarCreationService:GetValidationRules()
		end
		return p1.rules
	end,
	getBodyPartMaxTrianglesRule = function(p1, p2)
		return p1:getRules().MeshRules.BodyPartMaxTriangles[p2]
	end,
	getMakeupRules = function(p1)
		local MakeupRules = p1:getRules().MakeupRules
		local T = {}
		
		for i, MakeupRule in MakeupRules do
			if i ~= "ExcludeUVBounds" and i ~= "IncludeUVBounds" then
				T[i] = MakeupRule
			end
		end
		local AssetUVBounds = {}
		
		for i, ExcludeUVBound in MakeupRules.ExcludeUVBounds do
			if not AssetUVBounds[i] then
				AssetUVBounds[i] = {}
			end
			for _, Value in ExcludeUVBound do
				table.insert(AssetUVBounds[i], {
					isIncludeBound = false,
					MinBound = Value.MinBound,
					MaxBound = Value.MaxBound
				})
			end
		end
		for i, IncludeUVBound in MakeupRules.IncludeUVBounds do
			if not AssetUVBounds[i] then
				AssetUVBounds[i] = {}
			end
			table.insert(AssetUVBounds[i], {
				isIncludeBound = true,
				MinBound = IncludeUVBound.MinBound,
				MaxBound = IncludeUVBound.MaxBound
			})
		end
		T.AssetUVBounds = AssetUVBounds
		
		return T
	end,
	getAccessoryRules = function(p2, p3)
		for i, AccessoryRule in p2:getRules().AccessoryRules do
			local Data = {
				rigidAllowed = AccessoryRule.RigidAllowed,
				attachmentNames = {},
				bounds = {}
			}
			
			for _, Attachment in AccessoryRule.Attachments do
				table.insert(Data.attachmentNames, Attachment.Name)
				Data.bounds[Attachment.Name] = { size = Attachment.Size, offset = Attachment.Offset }
			end
			p3[i] = Data
		end
	end
}

function Module.getBodyPartRules(p4, p5)
	-- upvalues: Module (copy)
	for i, BodyPartRule in p4:getRules().BodyPartRules do
		local Config = { isBodyPart = true, bounds = {}, subParts = {} }
		
		for i1, Bound in BodyPartRule.Bounds do
			Config.bounds[i1] = { minSize = Bound.MinSize, maxSize = Bound.MaxSize }
		end
		for i2, SubPart in BodyPartRule.SubParts do
			local Config1 = { rigAttachmentToParent = {}, otherAttachments = {} }
			local RigAttachmentToParent = Module.rigAttachmentToParentMap[i2]
			
			for Name, Value in SubPart do
				if RigAttachmentToParent == Name then
					Config1.rigAttachmentToParent = {
						name = Name,
						bounds = { min = Value.LowerBound, max = Value.UpperBound }
					}
				else
					Config1.otherAttachments[Name] = {
						bounds = { min = Value.LowerBound, max = Value.UpperBound }
					}
				end
			end
			Config.subParts[i2] = Config1
		end
		p5[i] = Config
	end
end

function Module.getFullBodyRulesBounds(p6)
	local T = {}
	
	for i, Bound in p6:getRules().FullBodyRules.Bounds do
		T[i] = { minSize = Bound.MinSize, maxSize = Bound.MaxSize }
	end
	return T
end

function Module:getLCSizeLimit(p7, Object)
	-- upvalues: Module (copy)
	for _, Attachment in Module:getRules().AccessoryRules[p7].Attachments do
		if Object:FindFirstChild(Attachment.Name) then
			return true, Attachment.Size
		end
	end
	return false, nil
end

return Module