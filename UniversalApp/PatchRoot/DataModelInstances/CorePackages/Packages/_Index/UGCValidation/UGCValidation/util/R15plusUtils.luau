-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local Parent = script.Parent.Parent
local ConstantsModule = require(Parent.Constants)
local _ = require(Parent.util.Types)
local T = nil
local Flags = Parent.flags
local GetFFlagUGCValidationAllowHRDUploadModule = require(Flags.getFFlagUGCValidationAllowHRDUpload)
local GetFFlagDebugAllowHRDUploadOnBundleBackendModule = require(Flags.getFFlagDebugAllowHRDUploadOnBundleBackend)
local List = {
	"Index",
	"Middle",
	"Pinky",
	"Ring",
	"Thumb"
}

local function buildDrdSchema(Str)
	-- upvalues: List (copy)
	local T = {}
	
	for _, Value in List do
		local HandName: string = `{Str}Hand{Value}`
		T[`{HandName}1`] = {
			ClassName = "Bone",
			_children = {
				[`{HandName}2`] = {
					ClassName = "Bone",
					_children = { [`{HandName}3`] = { ClassName = "Bone" } }
				}
			}
		}
	end
	return T
end

local Config = {
	HeadBase = {
		ClassName = "Bone",
		_children = {
			FaceCenterAttachment = { ClassName = "Attachment" },
			FaceFrontAttachment = { ClassName = "Attachment" },
			HairAttachment = { ClassName = "Attachment" },
			HatAttachment = { ClassName = "Attachment" }
		}
	}
}
local Data = {
	Spine = {
		ClassName = "Bone",
		_children = {
			Chest = {
				ClassName = "Bone",
				_children = {
					BodyBackAttachment = { ClassName = "Attachment" },
					BodyFrontAttachment = { ClassName = "Attachment" },
					NeckRigAttachment = { ClassName = "Attachment" },
					NeckAttachment = { ClassName = "Attachment" },
					LeftClavicle = {
						ClassName = "Bone",
						_children = {
							LeftCollarAttachment = { ClassName = "Attachment" },
							LeftShoulderRigAttachment = { ClassName = "Attachment" }
						}
					},
					RightClavicle = {
						ClassName = "Bone",
						_children = {
							RightCollarAttachment = { ClassName = "Attachment" },
							RightShoulderRigAttachment = { ClassName = "Attachment" }
						}
					}
				}
			}
		}
	}
}
local Config1 = { LeftToeBase = { ClassName = "Bone" } }
local Config2 = { RightToeBase = { ClassName = "Bone" } }
local Left = buildDrdSchema("Left")
local Right = buildDrdSchema("Right")
local IsBackendBundleUpload = false
local JointLabels = nil
local JointLabels1 = nil
local Module = {
	JointRotationName = "JointRotation",
	setIsBackendBundleUpload = function(Value)
		-- upvalues: IsBackendBundleUpload (ref)
		IsBackendBundleUpload = Value
	end,
	checkFlagEnabledForAllowHrd = function(): boolean
		-- upvalues: GetFFlagUGCValidationAllowHRDUploadModule (copy), GetFFlagDebugAllowHRDUploadOnBundleBackendModule (copy), IsBackendBundleUpload (ref)
		return if GetFFlagUGCValidationAllowHRDUploadModule() then true elseif GetFFlagDebugAllowHRDUploadOnBundleBackendModule() and IsBackendBundleUpload then true else false
	end,
	getHrdJointLabels = function()
		-- upvalues: JointLabels (ref)
		if JointLabels == nil then
			JointLabels = Instance.new("HumanoidRigDescription"):GetJointLabels()
		end
		return JointLabels
	end,
	getDrdJointLabels = function()
		-- upvalues: JointLabels1 (ref)
		if JointLabels1 == nil then
			JointLabels1 = Instance.new("DigitsRigDescription"):GetJointLabels()
		end
		return JointLabels1
	end
}

function Module.getJointNameWhitelist()
	-- upvalues: T (ref), ConstantsModule (copy), Module (copy)
	if T ~= nil then
		return T
	end
	T = {}
	
	for i, _ in ConstantsModule.R15_STANDARD_JOINT_NAMES do
		T[i] = true
	end
	for _, Value in Module.getHrdJointLabels() do
		T[Value.Name] = true
	end
	for _, Value1 in Module.getDrdJointLabels() do
		T[`LeftHand{Value1.Name}`] = true
		T[`RightHand{Value1.Name}`] = true
	end
	return T
end

function Module.getNameWhitelistOfClassInSchema(Children, ClassName)
	-- upvalues: Module (copy)
	local T = {}
	
	for i, Child in Children do
		if Child.ClassName == ClassName then
			T[i] = true
		end
		if Child._children ~= nil then
			for i1, Value in Module.getNameWhitelistOfClassInSchema(Child._children, ClassName) do
				T[i1] = Value
			end
		end
	end
	return T
end

function Module.getSchemaFlatHierarchyList(Children, Tbl)
	-- upvalues: Module (copy)
	local T = {}
	
	for i, Child in Children do
		local Copy = table.clone(Tbl)
		table.insert(Copy, i)
		T[i] = { ClassName = Child.ClassName, path = Copy }
		
		if Child._children ~= nil then
			for i1, Value in Module.getSchemaFlatHierarchyList(Child._children, Copy) do
				T[i1] = Value
			end
		end
	end
	return T
end

function Module.getFingerFlatSuffixes()
	-- upvalues: List (copy)
	return List
end

function Module.getDrdSchema(Text)
	-- upvalues: Left (copy), Right (copy)
	if Text == "Left" then
		return Left
	elseif Text == "Right" then
		return Right
	else
		error("Invalid side: " .. Text)
	end
end

function Module.getAvatarBoneSchema(p1)
	-- upvalues: Config (copy), Data (copy), Config1 (copy), Config2 (copy), Left (copy), Right (copy)
	return if p1 == "Head" then Config elseif p1 == "UpperTorso" then Data elseif p1 == "LeftFoot" then Config1 elseif p1 == "RightFoot" then Config2 elseif p1 == "LeftHand" then Left elseif p1 == "RightHand" then Right else {}
end

return Module