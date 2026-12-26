-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 33.8ms ]]

local AnimationClipProvider = game:GetService("AnimationClipProvider")
local InsertService = game:GetService("InsertService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local EmoteUtilityFallbackKeyframeSequenceAssetId = game:DefineFastString("EmoteUtilityFallbackKeyframeSequenceAssetId", "10921261056")
local EmoteUtilityDefaultMoodFromCharacter = game:DefineFastFlag("EmoteUtilityDefaultMoodFromCharacter", false)
local EmoteUtilityUseIdleAnimationFallback = game:DefineFastFlag("EmoteUtilityUseIdleAnimationFallback", false)
local EmoteUtilityReportPoseAnimationDownloadFailure = game:DefineFastFlag("EmoteUtilityReportPoseAnimationDownloadFailure", false)
local EmoteUtilityRetargetPoses = game:DefineFastFlag("EmoteUtilityRetargetPoses", false)
local EmoteUtilityCanonicalR15RigUri = game:DefineFastString("EmoteUtilityCanonicalR15RigUri", "rbxasset://avatar/characterR15.rbxm")
local EmoteUtilityCurveRotationOnlyJoints = game:DefineFastFlag("EmoteUtilityCurveRotationOnlyJoints", false)
local EmoteUtilityMoodOverride = game:DefineFastFlag("EmoteUtilityMoodOverride", false)
local Module = {
	FallbackKeyframeSequenceAssetId = EmoteUtilityFallbackKeyframeSequenceAssetId,
	debugLoadAssetsFromFiles = false,
	mapAssetIdToFileName = nil,
	EmoteUtilitySupportAJU = true,
	FALLBACK_KEYFRAME_SEQUENCE_ASSET_URL = "http://www.roblox.com/asset/?id=" .. EmoteUtilityFallbackKeyframeSequenceAssetId
}
local T = {}

local function clearJointBlacklist()
	-- upvalues: T (ref)
	T = {}
end

local function blacklistJoint(Key)
	-- upvalues: T (ref)
	T[Key] = true
end

local function jointIsBlacklisted(JointBetween): boolean --[[ Line: 102 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: T (ref)
	return if T[JointBetween] then true else false
end

local function getCameraOffset(Degrees: number, ExtentsSize): number --[[ Line: 109 | Recovered 1 call inlined by the compiler ]]
	return math.sqrt(ExtentsSize.X ^ 2 + ExtentsSize.Y ^ 2 + ExtentsSize.Z ^ 2) / 2 * (1 / math.tan(math.rad(Degrees) / 2))
end

local function isOnRCC()
	local Success, Result = pcall(function(): boolean
		return game.GetService(game, "ThumbnailGenerator") ~= nil
	end)
	
	return Success and Result
end

local function getAnalyticsTarget(): string
	local Success, Result = pcall(function(): boolean
		return game.GetService(game, "ThumbnailGenerator") ~= nil
	end)
	
	return if Success and Result then "RCC" else "Client"
end

local function reportCounter(Text, p1)
	-- upvalues: RbxAnalyticsService (copy)
	local Success, Result = pcall(function(): boolean
		return game.GetService(game, "ThumbnailGenerator") ~= nil
	end)
	RbxAnalyticsService:ReportCounter((if Success and Result then "RCC" else "Client") .. "_" .. Text .. "_" .. (if p1 then "Success" else "Failure"))
end

local function getAnimationAndIsIdle(AnimationAssetIdOrUrl)
	-- upvalues: Module (copy), RbxAnalyticsService (copy)
	assert(typeof(AnimationAssetIdOrUrl) == "number" or typeof(AnimationAssetIdOrUrl) == "string", "getAnimationAndIsIdle expects animationAssetIdOrUrl to be a number or string")
	local Animation = nil
	local Asset = nil
	local Str = nil
	
	if typeof(AnimationAssetIdOrUrl) == "number" then
		local Asset2
		Asset, Asset2 = Module.LoadAsset(AnimationAssetIdOrUrl)
		
		if Asset and Asset2 then
			Animation = Asset2:GetChildren()[1]
		end
		Str = "EmoteUtility_LoadAsset"
	else
		local Result
		Asset, Result = pcall(function()
			-- upvalues: AnimationAssetIdOrUrl (copy)
			return game:GetObjects(AnimationAssetIdOrUrl)[1]
		end)
		
		if Asset and Result then
			Animation = Result
		end
		Str = "EmoteUtility_GetObjects"
	end
	local Success, Result1 = pcall(function(): boolean
		return game.GetService(game, "ThumbnailGenerator") ~= nil
	end)
	RbxAnalyticsService:ReportCounter((if Success and Result1 then "RCC" else "Client") .. "_" .. Str .. "_" .. (if Asset then "Success" else "Failure"))
	
	if not Asset or not Animation then
		local Text = Str .. "_Failed"
		local Success1, Result2 = pcall(function(): boolean
			return game.GetService(game, "ThumbnailGenerator") ~= nil
		end)
		RbxAnalyticsService:SendEventDeferred(if Success1 and Result2 then "RCC" else "Client", "EmoteUtility_getPoseAsset", Text, { animationAssetIdOrUrl = AnimationAssetIdOrUrl })
		
		return nil, nil
	end
	assert(Animation, "animation is non-nil. Silence type checker.")
	local Flag = false
	
	if Animation.ClassName == "Folder" then
		Flag = true
		local Pose = Animation:FindFirstChild("Pose", true) or Animation:FindFirstChild("pose", true)
		
		if Pose == nil then
			Pose = Animation:FindFirstChild("Idle", true) or Animation:FindFirstChild("idle", true)
		end
		if Pose then
			Animation = Pose:FindFirstChildWhichIsA("Animation", true)
		else
			Animation = Animation:FindFirstChildWhichIsA("Animation", true)
		end
	end
	return Animation, Flag
end

local function getAnimationClipByAssetId(Text: string)
	-- upvalues: Module (copy), AnimationClipProvider (copy), RbxAnalyticsService (copy)
	local v1 = nil
	local Success = nil
	
	if Module.debugLoadAssetsFromFiles then
		local v2 = nil
		
		for i in string.gmatch(Text, ".*id=([0-9]+)") do
			v2 = i
		end
		assert(v2, "assetId should be non-nil")
		local Number: number? = tonumber(v2)
		assert(Number, "assetIdAsNumber should be non-nil")
		local Asset2
		Success, Asset2 = Module.LoadAsset(Number)
		
		if Success and Asset2 then
			v1 = Asset2
		end
	else
		Success, v76 = pcall(function()
			-- upvalues: AnimationClipProvider (upval), Text (copy)
			return AnimationClipProvider:GetAnimationClipAsync(Text)
		end)
	end
	local Success1, Result = pcall(function(): boolean
		return game.GetService(game, "ThumbnailGenerator") ~= nil
	end)
	RbxAnalyticsService:ReportCounter((if Success1 and Result then "RCC" else "Client") .. "_" .. "EmoteUtility_GetAnimationClipAsync" .. "_" .. (if Success then "Success" else "Failure"))
	
	if Success then
		return v1
	else
		local Success2, Result1 = pcall(function(): boolean
			return game.GetService(game, "ThumbnailGenerator") ~= nil
		end)
		RbxAnalyticsService:SendEventDeferred(if Success2 and Result1 then "RCC" else "Client", "EmoteUtility_GetAnimationClip", "EmoteUtility_GetAnimationClip_GetAnimationClipAsyncFailed", { keyframeSequenceId = Text })
		
		return nil
	end
end

local function getControlNames(PoseKeyframe)
	local T = {}
	
	for _, NumberPose in PoseKeyframe:GetDescendants() do
		if NumberPose:IsA("NumberPose") and NumberPose.Parent and NumberPose.Parent:IsA("Folder") then
			T[NumberPose.Name] = true
		end
	end
	return T
end

local function getThumbnailKeyframeFromAnimationOrUrl(FallbackKeyframeSequenceAssetUrl, ThumbnailCharacterRotationNumberValueWithDefault, ThumbnailKeyframeNumberValueWithDefault)
	-- upvalues: getAnimationClipByAssetId (copy), Module (copy)
	local ThumbnailKeyframeNumberValueWithDefault1 = ThumbnailKeyframeNumberValueWithDefault
	local ThumbnailTimeNumberValueWithDefault = nil
	local AnimationClipByAssetId = nil
	
	if typeof(FallbackKeyframeSequenceAssetUrl) == "string" then
		AnimationClipByAssetId = getAnimationClipByAssetId(FallbackKeyframeSequenceAssetUrl)
	else
		ThumbnailKeyframeNumberValueWithDefault1 = Module.GetNumberValueWithDefault(FallbackKeyframeSequenceAssetUrl, "ThumbnailKeyframe", ThumbnailKeyframeNumberValueWithDefault)
		ThumbnailTimeNumberValueWithDefault = Module.GetNumberValueWithDefault(FallbackKeyframeSequenceAssetUrl, "ThumbnailTime", nil)
		AnimationClipByAssetId = Module.GetAnimationClip(FallbackKeyframeSequenceAssetUrl)
	end
	if not AnimationClipByAssetId then
		return nil
	end
	local AnimationRigData = AnimationClipByAssetId:FindFirstChildOfClass("AnimationRigData")
	
	if AnimationClipByAssetId:IsA("KeyframeSequence") then
		return Module.GetThumbnailKeyframe(ThumbnailKeyframeNumberValueWithDefault1, AnimationClipByAssetId, ThumbnailCharacterRotationNumberValueWithDefault), AnimationRigData
	elseif AnimationClipByAssetId:IsA("CurveAnimation") then
		return Module.GetThumbnailKeyframeFromCurve(ThumbnailTimeNumberValueWithDefault, AnimationClipByAssetId, ThumbnailCharacterRotationNumberValueWithDefault), AnimationRigData
	else
		error("Unsupported Animation type:" .. AnimationClipByAssetId.ClassName)
		
		return nil
	end
end

local function trySetProperty(p1, p2, p3)
	pcall(function()
		-- upvalues: p1 (copy), p2 (copy), p3 (copy)
		p1[p2] = p3
	end)
end

local function applyControlsFolder(Object, p1, Folder, p2)
	-- upvalues: EmoteUtilityMoodOverride (copy)
	if not p1 then return end
	assert(p1, "parentPose is non-nil. Silence type checker.")
	local Name = Object:FindFirstChild(p1.Name)
	
	if not Name then return end
	local Name1 = Name:FindFirstChild(Folder.Name)
	
	if not Name1 then return end
	for _, NumberPose in Folder:GetChildren() do
		if NumberPose:IsA("NumberPose") and (not EmoteUtilityMoodOverride or not p2 or not p2[NumberPose.Name]) then
			local Name2 = NumberPose.Name
			local Value = NumberPose.Value
			pcall(function()
				-- upvalues: Name1 (copy), Name2 (copy), Value (copy)
				Name1[Name2] = Value
			end)
		end
	end
end

local function applyKeyframeControls(p3, MoodKeyframe, MoodSkippedControls)
	-- upvalues: applyControlsFolder (copy), EmoteUtilityMoodOverride (copy)
	local function recurApplyControls(Folder, Folder1: Folder)
		-- upvalues: applyControlsFolder (upval), p3 (copy), EmoteUtilityMoodOverride (upval), MoodSkippedControls (copy), recurApplyControls (copy)
		if Folder1:IsA("Folder") then
			applyControlsFolder(p3, Folder, Folder1, if EmoteUtilityMoodOverride then MoodSkippedControls else nil)
			
			return
		end
		for _, Child in Folder1:GetChildren() do
			recurApplyControls(Folder1, Child)
		end
	end
	
	if MoodKeyframe then
		for _, Pos in MoodKeyframe:GetPoses() do
			recurApplyControls(nil, Pos)
		end
	end
end

local function applyKeyframeInner(Object, Keyframe, MoodSkippedControls)
	-- upvalues: Module (copy), T (ref), applyControlsFolder (copy), EmoteUtilityMoodOverride (copy), jointIsBlacklisted (copy)
	local function recurApplyPoses(Folder, Object1)
		-- upvalues: Object (copy), Module (upval), T (upval), applyControlsFolder (upval), EmoteUtilityMoodOverride (upval), MoodSkippedControls (copy), recurApplyPoses (copy), jointIsBlacklisted (upval)
		if Folder and Object1:IsA("Pose") then
			local Name = Object:FindFirstChild(Folder.Name)
			local JointBetween = Module.GetJointBetween(Name, (Object:FindFirstChild(Object1.Name)))
			
			if JointBetween and not jointIsBlacklisted(JointBetween) then
				assert(JointBetween, "joint is non-nil. Silence type checker.")
				JointBetween.Transform = Object1.CFrame
				T[JointBetween] = true
			end
		end
		if Object1:IsA("Folder") then
			applyControlsFolder(Object, Folder, Object1, if EmoteUtilityMoodOverride then MoodSkippedControls else nil)
			
			return
		end
		for _, Child in Object1:GetChildren() do
			recurApplyPoses(Object1, Child)
		end
	end
	
	if Keyframe then
		for _, Pos in pairs(Keyframe:GetPoses()) do
			if not Pos:IsA("Folder") then
				for _, Child in Pos:GetChildren() do
					recurApplyPoses(Pos, Child)
				end
			end
		end
	end
end

local function getRotatedKeyframe(Keyframe, Degrees: number)
	if not Degrees or Degrees == 0 then
		return Keyframe
	end
	assert(Degrees, "rotationDegrees is non-nil. Silence type checker.")
	local KeyframeClone = Keyframe:Clone()
	local Pos = KeyframeClone:GetPoses()[1]
	
	if Pos then
		local SubPos = Pos:GetSubPoses()[1]
		
		if SubPos then
			SubPos.CFrame *= CFrame.Angles(0, math.rad(Degrees), 0)
		end
	end
	return KeyframeClone
end

local function getRotationCFrame(Object, Time)
	if Object:IsA("EulerRotationCurve") then
		return Object:GetRotationAtTime(Time)
	elseif Object:IsA("RotationCurve") then
		return Object:GetValueAtTime(Time)
	else
		error("Unsupported rotation type:" .. Object.ClassName)
		
		return nil
	end
end

local function findAttachmentsRecur(Object, p4)
	-- upvalues: findAttachmentsRecur (copy)
	for _, Child in pairs(Object:GetChildren()) do
		if Child:IsA("Attachment") then
			p4[Child.Name] = Child
		elseif not Child:IsA("Tool") and not Child:IsA("Accoutrement") then
			findAttachmentsRecur(Child, p4)
		end
	end
end

local function findAttachmentsInTool(Parent) --[[ Line: 465 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: findAttachmentsRecur (copy)
	local T = {}
	findAttachmentsRecur(Parent, T)
	
	return T
end

local function findAttachmentsInCharacter(p5)
	-- upvalues: findAttachmentsRecur (copy)
	local T = {}
	findAttachmentsRecur(p5, T)
	
	return T
end

local function weldAttachments(p5, p6) --[[ Line: 477 | Recovered 1 call inlined by the compiler ]]
	local Weld = Instance.new("Weld")
	Weld.Part0 = p5.Parent
	Weld.Part1 = p6.Parent
	Weld.C0 = p5.CFrame
	Weld.C1 = p6.CFrame
	Weld.Parent = p5.Parent
	
	return Weld
end

local function attachToolToCharacter(Parent, Humanoid: Humanoid, Tool: Tool)
	-- upvalues: findAttachmentsRecur (copy), findAttachmentsInTool (copy), weldAttachments (copy)
	local AttachmentsInTool = findAttachmentsInTool(Parent)
	local AttachmentsInTool1 = findAttachmentsInTool(Tool)
	local Flag = false
	
	for _, Value in pairs(AttachmentsInTool1) do
		local AttachmentsInToolEntry = AttachmentsInTool[Value.Name]
		
		if AttachmentsInToolEntry then
			Flag = true
			local _ = weldAttachments(AttachmentsInToolEntry, Value)
		end
	end
	if Flag then
		Tool.Parent = Parent
		
		return
	end
	Tool.Parent = nil
	local Handle = Tool:FindFirstChild("Handle")
	local Grip = Tool.Grip
	
	if Handle and Grip then
		local RightGripAttachment = AttachmentsInTool.RightGripAttachment
		
		if RightGripAttachment then
			Handle.CFrame = RightGripAttachment.Parent.CFrame * RightGripAttachment.CFrame * Grip:Inverse()
		end
	end
	Humanoid:EquipTool(Tool)
end

local function getToolBodyLayersInPriorityOrder(p5)
	local List = {}
	
	local function addLayer(Keyframe, SourceRig) --[[ Line: 521 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: List (copy)
		if Keyframe then
			table.insert(List, { keyframe = Keyframe, sourceRig = SourceRig })
		end
	end
	
	if p5.suggestedKeyframeFromTool then
		local SuggestedKeyframeFromTool = p5.suggestedKeyframeFromTool
		local SuggestedToolSourceRig = p5.suggestedToolSourceRig
		addLayer(SuggestedKeyframeFromTool, SuggestedToolSourceRig)
		local PoseKeyframe = p5.poseKeyframe
		local PoseSourceRig = p5.poseSourceRig
		
		if PoseKeyframe then
			table.insert(List, { keyframe = PoseKeyframe, sourceRig = PoseSourceRig })
			
			return List
		end
	else
		local DefaultToolKeyframe = p5.defaultToolKeyframe
		local DefaultToolSourceRig = p5.defaultToolSourceRig
		addLayer(DefaultToolKeyframe, DefaultToolSourceRig)
		if p5.originalAnimationAssetId ~= nil then
			local PoseKeyframe = p5.poseKeyframe
			local PoseSourceRig = p5.poseSourceRig
			addLayer(PoseKeyframe, PoseSourceRig)
		end
	end
	return List
end

local function applyR15KeyframeWithTool(Parent, Humanoid, Tool, p5)
	-- upvalues: getToolBodyLayersInPriorityOrder (copy), applyKeyframeInner (copy), attachToolToCharacter (copy)
	for _, Value in getToolBodyLayersInPriorityOrder(p5) do
		applyKeyframeInner(Parent, Value.keyframe)
	end
	attachToolToCharacter(Parent, Humanoid, Tool)
end

local function rotationBetween(Vector, p6): CFrame
	local CrossProduct = Vector:Cross(p6)
	
	if CrossProduct.Magnitude < 0.000001 then
		return CFrame.new()
	else
		return CFrame.fromAxisAngle(CrossProduct.Unit, (math.atan2(CrossProduct.Magnitude, (Vector:Dot(p6)))))
	end
end

local function asAnimatableJoint(Child) --[[ Line: 591 | Recovered 5 calls inlined by the compiler ]]
	return if Child and Child:IsA("Motor6D") then Child elseif Child and Child:IsA("AnimationConstraint") and Child.Attachment0 and Child.Attachment1 then Child else nil
end

local function findJointInPart(Object, ChildName, ChildName1)
	-- upvalues: asAnimatableJoint (copy)
	local ChildName2 = Object:FindFirstChild(ChildName)
	local ChildName3 = ChildName2 and ChildName2:FindFirstChild(ChildName1)
	
	return asAnimatableJoint(ChildName3)
end

local function findBodyJoint(Parent, ChildName)
	-- upvalues: asAnimatableJoint (copy)
	local ChildName1 = nil
	for _, Part in Parent:GetChildren() do
		if Part:IsA("BasePart") then
			ChildName1 = Part:FindFirstChild(ChildName, true)
			
			if ChildName1 and (ChildName1:IsA("Bone") or asAnimatableJoint(ChildName1)) then
				return ChildName1
			end
		end
	end
	return nil
end

local function getJointLocalFrames(Weld)
	if Weld:IsA("Motor6D") then
		return Weld.C0, Weld.C1
	else
		local function inPart(Attachment)
			local AttachmentCFrame = Attachment.CFrame
			local Parent = Attachment.Parent
			while Parent and Parent:IsA("Bone") do
				AttachmentCFrame = Parent.CFrame * AttachmentCFrame
				Parent = Parent.Parent
			end
			return AttachmentCFrame
		end
		
		return inPart(Weld.Attachment0), (inPart(Weld.Attachment1))
	end
end

local function getArmRestGeometry(Object, Text)
	-- upvalues: asAnimatableJoint (copy)
	local Text1 = Text .. "Shoulder"
	local Child = Object:FindFirstChild(Text .. "UpperArm")
	local Text2 = Child and Child:FindFirstChild(Text1)
	local AsAnimatableJointResult = asAnimatableJoint(Text2)
	local Text3 = Text .. "Elbow"
	local Child1 = Object:FindFirstChild(Text .. "LowerArm")
	local Text4 = Child1 and Child1:FindFirstChild(Text3)
	local AsAnimatableJointResult1 = asAnimatableJoint(Text4)
	local Text5 = Text .. "Wrist"
	local Child2 = Object:FindFirstChild(Text .. "Hand")
	local Text6 = Child2 and Child2:FindFirstChild(Text5)
	local AsAnimatableJointResult2 = asAnimatableJoint(Text6)
	
	if not AsAnimatableJointResult or not AsAnimatableJointResult1 or not AsAnimatableJointResult2 then
		return nil
	end
	local C0 = nil
	local C1 = nil
	if AsAnimatableJointResult:IsA("Motor6D") then
		C0 = AsAnimatableJointResult.C0
		C1 = AsAnimatableJointResult.C1
	else
		local function inPart(Attachment)
			local AttachmentCFrame = Attachment.CFrame
			local Parent = Attachment.Parent
			while Parent and Parent:IsA("Bone") do
				AttachmentCFrame = Parent.CFrame * AttachmentCFrame
				Parent = Parent.Parent
			end
			return AttachmentCFrame
		end
		
		C0 = inPart(AsAnimatableJointResult.Attachment0)
		C1 = inPart(AsAnimatableJointResult.Attachment1)
	end
	local C1_1 = nil
	local C0_1 = nil
	if AsAnimatableJointResult1:IsA("Motor6D") then
		C0_1 = AsAnimatableJointResult1.C0
		C1_1 = AsAnimatableJointResult1.C1
	else
		local function inPart(Attachment)
			local AttachmentCFrame = Attachment.CFrame
			local Parent = Attachment.Parent
			while Parent and Parent:IsA("Bone") do
				AttachmentCFrame = Parent.CFrame * AttachmentCFrame
				Parent = Parent.Parent
			end
			return AttachmentCFrame
		end
		
		C0_1 = inPart(AsAnimatableJointResult1.Attachment0)
		C1_1 = inPart(AsAnimatableJointResult1.Attachment1)
	end
	local C0_2 = nil
	if AsAnimatableJointResult2:IsA("Motor6D") then
		C0_2 = AsAnimatableJointResult2.C0
		local _ = AsAnimatableJointResult2.C1
	else
		local function inPart(Attachment)
			local AttachmentCFrame = Attachment.CFrame
			local Parent = Attachment.Parent
			while Parent and Parent:IsA("Bone") do
				AttachmentCFrame = Parent.CFrame * AttachmentCFrame
				Parent = Parent.Parent
			end
			return AttachmentCFrame
		end
		
		C0_2 = inPart(AsAnimatableJointResult2.Attachment0)
		local _ = inPart(AsAnimatableJointResult2.Attachment1)
	end
	local ScaledC = C0 * C1:Inverse()
	local ScaledScaledC = ScaledC * C0_1
	local ScaledScaledScaledC = ScaledScaledC * C1_1:Inverse()
	
	return {
		shoulderFrame = C0,
		elbowFrame = ScaledScaledC,
		upperDirection = (ScaledScaledC.Position - ScaledC.Position).Unit,
		lowerDirection = ((ScaledScaledScaledC * C0_2).Position - ScaledScaledScaledC.Position).Unit
	}
end

local function ensureRigDescription(Parent): boolean
	-- upvalues: findBodyJoint (copy), getArmRestGeometry (copy), rotationBetween (copy)
	if Parent:FindFirstChildWhichIsA("HumanoidRigDescription", true) then
		return false
	end
	local HumanoidRigDescription = Instance.new("HumanoidRigDescription")
	local JointNames = HumanoidRigDescription:GetJointNames()
	
	for _, EnumItem in Enum.RigLabel:GetEnumItems() do
		if table.find(JointNames, EnumItem.Name) then
			local BodyJoint = findBodyJoint(Parent, EnumItem.Name)
			
			if BodyJoint then
				HumanoidRigDescription:SetJoint(EnumItem, BodyJoint)
			end
		end
	end
	for _, Value in {
		{
			name = "Right",
			outward = Vector3.new(1, 0, 0),
			shoulder = Enum.RigLabel.RightShoulder,
			elbow = Enum.RigLabel.RightElbow
		},
		{
			name = "Left",
			outward = Vector3.new(-1, -0, -0),
			shoulder = Enum.RigLabel.LeftShoulder,
			elbow = Enum.RigLabel.LeftElbow
		}
	} do
		local ArmRestGeometry = getArmRestGeometry(Parent, Value.name)
		
		if ArmRestGeometry then
			HumanoidRigDescription:SetTposeAdjustment(Value.shoulder, rotationBetween(ArmRestGeometry.shoulderFrame:VectorToObjectSpace(ArmRestGeometry.upperDirection), ArmRestGeometry.shoulderFrame:VectorToObjectSpace(Value.outward)))
			HumanoidRigDescription:SetTposeAdjustment(Value.elbow, rotationBetween(ArmRestGeometry.elbowFrame:VectorToObjectSpace(ArmRestGeometry.lowerDirection), ArmRestGeometry.elbowFrame:VectorToObjectSpace(ArmRestGeometry.upperDirection)))
		end
	end
	HumanoidRigDescription.Parent = Parent
	
	return true
end

local function restsArmsDown(p6): boolean
	-- upvalues: getArmRestGeometry (copy)
	for _, Value in { "Right", "Left" } do
		local ArmRestGeometry = getArmRestGeometry(p6, Value)
		
		if ArmRestGeometry and math.deg((math.acos((math.clamp(ArmRestGeometry.upperDirection:Dot(Vector3.new(-0, -1, -0)), -1, 1))))) > 30 then
			return false
		end
	end
	return true
end

Module.RestsArmsDown = restsArmsDown
Module.EnsureRigDescription = ensureRigDescription
local v3 = nil

local function loadCanonicalR15Rig()
	-- upvalues: v3 (ref), EmoteUtilityCanonicalR15RigUri (copy), ensureRigDescription (copy), RbxAnalyticsService (copy)
	if v3 then return end
	local Success, Result = pcall(function()
		-- upvalues: EmoteUtilityCanonicalR15RigUri (upval)
		return game:GetObjects(EmoteUtilityCanonicalR15RigUri)[1]
	end)
	local AnimationRigData = nil
	
	if Success and Result and Result:IsA("Model") then
		ensureRigDescription(Result)
		local AnimationRigData1 = Instance.new("AnimationRigData")
		
		if AnimationRigData1:LoadFromModel(Result) then
			AnimationRigData = AnimationRigData1
		end
	end
	local HasAnimationRigData = AnimationRigData ~= nil
	local Success1, Result1 = pcall(function(): boolean
		return game.GetService(game, "ThumbnailGenerator") ~= nil
	end)
	RbxAnalyticsService:ReportCounter((if Success1 and Result1 then "RCC" else "Client") .. "_" .. "EmoteUtility_GetCanonicalR15Rig" .. "_" .. (if HasAnimationRigData then "Success" else "Failure"))
	v3 = AnimationRigData
end

local List = {
	Enum.AnimationPriority.Action4, Enum.AnimationPriority.Action3,
	Enum.AnimationPriority.Action2, Enum.AnimationPriority.Action,
	Enum.AnimationPriority.Movement, Enum.AnimationPriority.Idle
}
local Meta = setmetatable({}, { __mode = "k" })

local function stopRetargetedTracks(Parent)
	-- upvalues: Meta (copy)
	local Entry = Meta[Parent]
	
	if not Entry then return end
	for _, Value in Entry do
		Value:Stop(0)
		Value:Destroy()
	end
	Meta[Parent] = nil
end

local function applyKeyframesRetargeted(Parent, Parent1, List1): boolean
	-- upvalues: v3 (ref), ensureRigDescription (copy), stopRetargetedTracks (copy), Meta (copy), AnimationClipProvider (copy), List (copy)
	local SourceRigs = {}
	
	for i, Value in List1 do
		local SourceRig = Value.sourceRig or v3
		
		if not SourceRig then
			return false
		end
		SourceRigs[i] = SourceRig
	end
	for _, AnimationConstraint in Parent:GetDescendants() do
		if AnimationConstraint:IsA("AnimationConstraint") then
			AnimationConstraint.Enabled = true
		end
	end
	local Animator = Parent1:FindFirstChildOfClass("Animator")
	
	if ensureRigDescription(Parent) and Animator then
		Animator:Destroy()
		Animator = nil
	end
	if not Animator then
		local Animator1 = Instance.new("Animator")
		Animator1.Parent = Parent1
		Animator = Animator1
	end
	assert(Animator, "animator is non-nil. Silence type checker.")
	stopRetargetedTracks(Parent)
	local AnimationTracks = {}
	Meta[Parent] = AnimationTracks
	local Count = 1
	
	for i, Value1 in List1 do
		local KeyframeSeq = Instance.new("KeyframeSequence")
		
		for _, Time in { 0, 1 } do
			local Keyframe = Value1.keyframe:Clone()
			Keyframe.Time = Time
			Keyframe.Parent = KeyframeSeq
		end
		SourceRigs[i]:Clone().Parent = KeyframeSeq
		local Animation = Instance.new("Animation")
		Animation.AnimationId = AnimationClipProvider:RegisterActiveAnimationClip(KeyframeSeq)
		local AnimationTrack = Animator:LoadAnimation(Animation)
		AnimationTrack.Priority = List[math.min(Count, #List)]
		AnimationTrack:Play(0)
		table.insert(AnimationTracks, AnimationTrack)
		Count += 1
	end
	Animator:StepAnimations(1 / 30)
	
	return true
end

local function getMainThumbnailKeyframe(Object, AnimationAssetIdOrUrl, Enabled, Enabled1)
	-- upvalues: getAnimationAndIsIdle (copy), Module (copy), getThumbnailKeyframeFromAnimationOrUrl (copy), EmoteUtilityUseIdleAnimationFallback (copy)
	local v4 = nil
	local v5 = nil
	local Flag = false
	local AnimationId = nil
	
	if AnimationAssetIdOrUrl then
		AnimationId = AnimationAssetIdOrUrl
		local AnimationAndIsIdle, AnimationAndIsIdle2 = getAnimationAndIsIdle(AnimationAssetIdOrUrl)
		
		if AnimationAndIsIdle == nil then
			return nil, Flag, AnimationId
		end
		assert(AnimationAndIsIdle, "animation is non-nil. Silence type checker.")
		
		if not AnimationAndIsIdle2 then
			Flag = true
		end
		v4, v178 = getThumbnailKeyframeFromAnimationOrUrl(AnimationAndIsIdle, if Enabled then Module.GetNumberValueWithDefault(AnimationAndIsIdle, "ThumbnailCharacterRotation", 0) else 0)
	elseif Enabled1 then
		local FallbackKeyframeSequenceAssetUrl = Module.FALLBACK_KEYFRAME_SEQUENCE_ASSET_URL
		local Animate = Object:FindFirstChild("Animate")
		
		if Animate then
			local Pose = Animate:FindFirstChild("Pose") or Animate:FindFirstChild("pose")
			
			if not Pose and EmoteUtilityUseIdleAnimationFallback then
				Pose = Animate:FindFirstChild("Idle") or Animate:FindFirstChild("idle")
			end
			local Animation = if Pose then Pose:FindFirstChildOfClass("Animation") else nil
			
			if Animation then
				FallbackKeyframeSequenceAssetUrl = Animation
			end
		end
		v4, v178 = getThumbnailKeyframeFromAnimationOrUrl(FallbackKeyframeSequenceAssetUrl, 0, 1)
		AnimationId = if typeof(FallbackKeyframeSequenceAssetUrl) == "string" then FallbackKeyframeSequenceAssetUrl else FallbackKeyframeSequenceAssetUrl.AnimationId
	end
	return v4, Flag, AnimationId, v5
end

local function getMoodThumbnailKeyframe(AnimationAssetIdOrUrl)
	-- upvalues: getAnimationAndIsIdle (copy), getThumbnailKeyframeFromAnimationOrUrl (copy)
	if not AnimationAssetIdOrUrl then
		return nil
	end
	assert(AnimationAssetIdOrUrl, "moodAssetId is non-nil. Silence type checker.")
	local AnimationAndIsIdle, _ = getAnimationAndIsIdle(AnimationAssetIdOrUrl)
	
	if AnimationAndIsIdle == nil then
		return nil
	else
		assert(AnimationAndIsIdle, "animation is non-nil. Silence type checker.")
		
		return getThumbnailKeyframeFromAnimationOrUrl(AnimationAndIsIdle, 0)
	end
end

local function getToolKeyframes(Object, p7)
	-- upvalues: Module (copy)
	local Keyframe = nil
	local ThumbnailKeyframe = nil
	local AnimationRigData = nil
	local AnimationRigData1 = nil
	local Tool = Object:FindFirstChildOfClass("Tool")
	
	if not Tool then
		return nil, nil
	end
	assert(Tool, "tool is non-nil. Silence type checker.")
	local Flag = false
	
	if not p7 then
		Keyframe = Tool:FindFirstChild("ThumbnailPose")
		
		if Keyframe and Keyframe:IsA("Keyframe") then
			Flag = true
			AnimationRigData = Keyframe:FindFirstChildOfClass("AnimationRigData")
		end
	end
	if not Flag then
		Keyframe = nil
		local Animate = Object:FindFirstChild("Animate")
		
		if not Animate then
			return nil, nil
		end
		assert(Animate, "animateScript is non-nil. Silence type checker.")
		local Toolnone = Animate:FindFirstChild("toolnone")
		
		if not Toolnone then
			return nil, nil
		end
		assert(Toolnone, "toolNoneStringValue is non-nil. Silence type checker.")
		local ToolNoneAnim = Toolnone:FindFirstChild("ToolNoneAnim")
		
		if ToolNoneAnim then
			local AnimationClip = Module.GetAnimationClip(ToolNoneAnim)
			
			if not AnimationClip then
				return nil, nil
			end
			assert(AnimationClip, "toolAnimationClip is non-nil. Silence type checker.")
			assert(AnimationClip:IsA("KeyframeSequence"), "ToolNoneAnim must be a KeyframeSequence")
			ThumbnailKeyframe = Module.GetThumbnailKeyframe(nil, AnimationClip, 0)
			AnimationRigData1 = AnimationClip:FindFirstChildOfClass("AnimationRigData")
			
			if not Tool:IsDescendantOf(Object) then
				return nil, nil
			end
		end
	end
	return Keyframe, ThumbnailKeyframe, AnimationRigData, AnimationRigData1
end

local function getAttachmentCFrame(Attachment)
	-- upvalues: EmoteUtilityRetargetPoses (copy)
	local AttachmentCFrame = Attachment.CFrame
	local Parent = Attachment.Parent
	while Parent and Parent:IsA("Bone") do
		if EmoteUtilityRetargetPoses then
			AttachmentCFrame = Parent.CFrame * Parent.Transform * AttachmentCFrame
		else
			AttachmentCFrame = Parent.CFrame * AttachmentCFrame
		end
		Parent = Parent.Parent
	end
	return AttachmentCFrame
end

local function getJointParts(Weld)
	if Weld:IsA("JointInstance") then
		return Weld.Part0, Weld.Part1
	elseif Weld:IsA("Constraint") then
		local Attachment0 = Weld.Attachment0
		local Attachment1 = Weld.Attachment1
		
		return Attachment0 and Attachment0:FindFirstAncestorWhichIsA("BasePart"), Attachment1 and Attachment1:FindFirstAncestorWhichIsA("BasePart")
	else
		return nil, nil
	end
end

local function applyCFrame(Part, Part1, Weld, Scale)
	-- upvalues: getAttachmentCFrame (copy)
	if Weld:IsA("AnimationConstraint") then
		Part1.CFrame = Part.CFrame * getAttachmentCFrame(Weld.Attachment0) * Scale * getAttachmentCFrame(Weld.Attachment1):Inverse()
		
		return
	end
	if Weld:IsA("Motor6D") then
		local C0 = Weld.C0
		local C1 = Weld.C1
		Part1.Anchored = true
		Part1.CFrame = Part.CFrame * C0 * Scale * C1:Inverse()
	end
end

local function getJointPose(Motor)
	if Motor:IsA("AnimationConstraint") then
		return Motor.Transform
	end
	if not Motor:IsA("Motor6D") then
		error("Unsupported joint type:" .. Motor.ClassName)
		
		return CFrame.new()
	end
	local Transform = Motor.Transform
	
	if Motor.CurrentAngle ~= 0 then
		Transform *= CFrame.Angles(0, 0, Motor.CurrentAngle)
	end
	return Transform
end

function Module.ForceAnimationToStep(Object)
	-- upvalues: getJointParts (copy), getJointPose (copy), applyCFrame (copy)
	local List = { (Object:FindFirstChild("HumanoidRootPart")) }
	local T = {}
	local List1 = {}
	while #List > 0 do
		local Removed = table.remove(List, 1)
		
		if T[Removed] then continue end
		T[Removed] = true
		
		for _, Joint in Removed:GetJoints() do
			if Joint:IsA("Motor6D") or Joint:IsA("AnimationConstraint") then
				local JointParts, JointParts2 = getJointParts(Joint)
				
				if JointParts == Removed and JointParts2 and not T[JointParts2] then
					table.insert(List1, { part0 = Removed, part1 = JointParts2, joint = Joint })
					table.insert(List, JointParts2)
				end
			end
		end
	end
	for _, AnimationConstraint in Object:GetDescendants() do
		if AnimationConstraint:IsA("AnimationConstraint") then
			AnimationConstraint.Enabled = false
		end
	end
	for _, Value in List1 do
		local Joint = Value.joint
		
		if Joint:IsA("Motor6D") or Joint:IsA("AnimationConstraint") then
			applyCFrame(Value.part0, Value.part1, Joint, (getJointPose(Joint)))
		end
	end
end

function Module.LoadAsset(AnimationAssetIdOrUrl)
	-- upvalues: Module (copy), InsertService (copy)
	local Success, Result = pcall(function()
		-- upvalues: Module (upval), AnimationAssetIdOrUrl (copy), InsertService (upval)
		if Module.debugLoadAssetsFromFiles and Module.mapAssetIdToFileName then
			return InsertService:LoadLocalAsset("rbxasset://" .. Module.mapAssetIdToFileName(AnimationAssetIdOrUrl))
		else
			return InsertService:LoadAsset(AnimationAssetIdOrUrl)
		end
	end)
	
	return Success, Result
end

function Module.SetDebugLoadAssetsFromFiles(DebugLoadAssetsFromFiles, MapAssetIdToFileName)
	-- upvalues: Module (copy)
	Module.debugLoadAssetsFromFiles = DebugLoadAssetsFromFiles
	Module.mapAssetIdToFileName = MapAssetIdToFileName
end

function Module.GetJointBetween(Part, Name)
	if not Part or not Name then
		return nil
	end
	assert(Part, "part0 is non-nil. Silence type checker.")
	assert(Name, "part1 is non-nil. Silence type checker.")
	
	for _, Child in Name:GetChildren() do
		if Child:IsA("Motor6D") and Child.Part0 == Part then
			return Child
		elseif Child:IsA("AnimationConstraint") and Child.Part0 == Part then
			return Child
		end
	end
	return nil
end

Module.GetMotor6DBetween = Module.GetJointBetween

function Module.PoseKeyframeHasFaceAnimation(PoseKeyframe): boolean
	if not PoseKeyframe then
		return false
	end
	assert(PoseKeyframe, "poseKeyframe is non-nil. Silence type checker.")
	
	local function recurHasFaceAnimation(Folder: Folder): boolean
		-- upvalues: recurHasFaceAnimation (copy)
		if Folder:IsA("Folder") then
			return true
		end
		for _, Child in Folder:GetChildren() do
			if recurHasFaceAnimation(Child) then
				return true
			end
		end
		return false
	end
	
	for _, Pos in pairs(PoseKeyframe:GetPoses()) do
		if recurHasFaceAnimation(Pos) then
			return true
		end
	end
	return false
end

function Module.ApplyKeyframe(p7, p8)
	-- upvalues: T (ref), applyKeyframeInner (copy), Module (copy)
	T = {}
	applyKeyframeInner(p7, p8)
	T = {}
	local Success, Result = pcall(function(): boolean
		return game.GetService(game, "ThumbnailGenerator") ~= nil
	end)
	
	if Success and Result then
		Module.ForceAnimationToStep(p7)
	end
end

function Module.GetNumberValueWithDefault(KeyframeSequenceId, ChildName, ThumbnailKeyframeNumberValueWithDefault)
	local ThumbnailKeyframeNumberValueWithDefault1 = ThumbnailKeyframeNumberValueWithDefault
	local ChildName1 = KeyframeSequenceId:FindFirstChild(ChildName)
	
	if ChildName1 and ChildName1:IsA("NumberValue") then
		ThumbnailKeyframeNumberValueWithDefault1 = ChildName1.Value
	end
	return ThumbnailKeyframeNumberValueWithDefault1
end

function Module.GetAnimationClip(Object)
	-- upvalues: getAnimationClipByAssetId (copy)
	if Object:IsA("KeyframeSequence") then
		return Object
	elseif Object:IsA("CurveAnimation") then
		return Object
	elseif Object:IsA("Animation") then
		return (getAnimationClipByAssetId(Object.AnimationId))
	else
		error("Cannot get AnimationClip from type:" .. Object.ClassName)
		
		return nil
	end
end

function Module.GetThumbnailKeyframe(ThumbnailKeyframeNumberValueWithDefault: number, AnimationClip, p7)
	-- upvalues: getRotatedKeyframe (copy)
	local Keyframes = AnimationClip:GetKeyframes()
	
	return (getRotatedKeyframe(if ThumbnailKeyframeNumberValueWithDefault and ThumbnailKeyframeNumberValueWithDefault > 0 and ThumbnailKeyframeNumberValueWithDefault <= #Keyframes then Keyframes[ThumbnailKeyframeNumberValueWithDefault] else Keyframes[math.ceil(#Keyframes / 2)], p7))
end

function Module.GetCurveAnimationTimeLength(Object): number
	local Largest = 0
	
	for _, FloatCurve in Object:GetDescendants() do
		if FloatCurve:IsA("FloatCurve") and FloatCurve.Length ~= 0 then
			Largest = math.max(Largest, FloatCurve:GetKeyAtIndex(FloatCurve.Length).Time)
		end
	end
	return Largest
end

function Module.GetThumbnailKeyframeFromCurve(Time: number, Object, p7)
	-- upvalues: Module (copy), EmoteUtilityCurveRotationOnlyJoints (copy), getRotationCFrame (copy), getRotatedKeyframe (copy)
	local CurveAnimationTimeLength: number = Module.GetCurveAnimationTimeLength(Object)
	
	if not Time or Time < 0 or CurveAnimationTimeLength < Time then
		Time = CurveAnimationTimeLength / 2
	end
	assert(Time, "thumbnailTime should be non-nil. Silence type checker")
	local Set = { Position = true, Rotation = true }
	
	local function hasSubFolders(Object): boolean
		for _, Folder in Object:GetChildren() do
			if Folder:IsA("Folder") then
				return true
			end
		end
		return false
	end
	
	local function recurGenerateKeyframe(Parent, Object)
		-- upvalues: EmoteUtilityCurveRotationOnlyJoints (upval), getRotationCFrame (upval), Time (ref), Set (copy), recurGenerateKeyframe (copy)
		local Pose = nil
		local Position = Object:FindFirstChild("Position")
		local Rotation = Object:FindFirstChild("Rotation")
		
		if if EmoteUtilityCurveRotationOnlyJoints then Position or Rotation else Position and Rotation then
			local RotationCFrame = if Rotation then getRotationCFrame(Rotation, Time) else CFrame.new()
			
			if not RotationCFrame and EmoteUtilityCurveRotationOnlyJoints then
				RotationCFrame = CFrame.new()
			end
			if RotationCFrame then
				if Position then
					RotationCFrame += Vector3.new(table.unpack(Position:GetValueAtTime(Time)))
				end
				local Pose1 = Instance.new("Pose")
				Pose1.CFrame = RotationCFrame
				Pose1.Name = Object.Name
				Pose1.Parent = Parent
				Pose = Pose1
			end
		else
			local Flag = false
			
			for _, Folder in Object:GetChildren() do
				if Folder:IsA("Folder") then
					Flag = true
					break
				end
			end
			if Flag then
				local Pose2 = Instance.new("Pose")
				Pose2.CFrame = CFrame.new()
				Pose2.Name = Object.Name
				Pose2.Parent = Parent
				Pose = Pose2
			else
				local Folder1 = Instance.new("Folder")
				Folder1.Name = Object.Name
				Folder1.Parent = Parent
				Pose = Folder1
			end
		end
		for _, Child in Object:GetChildren() do
			if Child:IsA("FloatCurve") and not Set[Child] then
				local NumberPose = Instance.new("NumberPose")
				NumberPose.Name = Child.Name
				local ValueAtTime = Child:GetValueAtTime(Time) or 0
				assert(ValueAtTime, "valueAtTime should be non-nil. Silence type checker.")
				NumberPose.Value = ValueAtTime
				NumberPose.Parent = Pose
			elseif Child:IsA("Folder") then
				recurGenerateKeyframe(Pose, Child)
			end
		end
	end
	
	local Keyframe = Instance.new("Keyframe")
	Keyframe.Name = Object.Name
	Keyframe.Time = Time
	
	for _, Folder in Object:GetChildren() do
		if Folder:IsA("Folder") then
			recurGenerateKeyframe(Keyframe, Folder)
		end
	end
	return (getRotatedKeyframe(Keyframe, p7))
end

function Module.ClearPlayerCharacterFace(Object)
	local FaceControls = Object:FindFirstChildWhichIsA("FaceControls", true)
	
	if FaceControls then
		local Parent = FaceControls.Parent
		local FaceControls1 = Instance.new("FaceControls")
		FaceControls1.Parent = Parent
		
		for _, Child in FaceControls:GetChildren() do
			Child.Parent = FaceControls1
		end
		FaceControls:Destroy()
	end
end

function Module.AdjustArmOnR6ForTool(Object)
	local Tool = Object:FindFirstChildOfClass("Tool")
	local Torso = Object:FindFirstChild("Torso")
	
	if Torso then
		local RightShoulder = Torso:FindFirstChild("Right Shoulder")
		
		if RightShoulder then
			if Tool then
				RightShoulder.CurrentAngle = math.pi / 2
				RightShoulder.DesiredAngle = math.pi / 2
				
				return
			end
			RightShoulder.CurrentAngle = 0
			RightShoulder.DesiredAngle = 0
		end
	end
end

function Module.SetPlayerCharacterFace(Object, AnimationAssetIdOrUrl)
	-- upvalues: getAnimationAndIsIdle (copy), getThumbnailKeyframeFromAnimationOrUrl (copy), Module (copy)
	if not AnimationAssetIdOrUrl then return end
	if AnimationAssetIdOrUrl == "" then return end
	if AnimationAssetIdOrUrl == 0 then return end
	assert(typeof(AnimationAssetIdOrUrl) == "number" or typeof(AnimationAssetIdOrUrl) == "string", "EmoteUtility.SetPlayerCharacterFace expects animationAssetIdOrUrl to be a number or string")
	
	if not Object:FindFirstChildOfClass("Humanoid") then return end
	local v4 = nil
	if AnimationAssetIdOrUrl then
		assert(AnimationAssetIdOrUrl, "moodAssetId is non-nil. Silence type checker.")
		local AnimationAndIsIdle, _ = getAnimationAndIsIdle(AnimationAssetIdOrUrl)
		
		if AnimationAndIsIdle == nil then
			v4 = nil
		else
			assert(AnimationAndIsIdle, "animation is non-nil. Silence type checker.")
			v4 = getThumbnailKeyframeFromAnimationOrUrl(AnimationAndIsIdle, 0)
		end
	else
		v4 = nil
	end
	if v4 then
		Module.ClearPlayerCharacterFace(Object)
		Module.ApplyKeyframe(Object, v4)
	end
end

function Module.SetPlayerCharacterNeutralPose(Object)
	-- upvalues: Module (copy), EmoteUtilityRetargetPoses (copy)
	local Humanoid = Object:FindFirstChildOfClass("Humanoid")
	
	if not Humanoid then return end
	assert(Humanoid, "humanoid should be non-nil. Silence type checker.")
	Humanoid:BuildRigFromAttachments()
	
	if Humanoid.RigType == Enum.HumanoidRigType.R15 then
		Module.ClearPlayerCharacterFace(Object)
		
		local function recurResetJoint(Object)
			-- upvalues: EmoteUtilityRetargetPoses (upval), recurResetJoint (copy)
			if Object:IsA("Motor6D") then
				Object.Transform = CFrame.new()
			elseif Object:IsA("AnimationConstraint") then
				Object.Transform = CFrame.new()
			elseif EmoteUtilityRetargetPoses and Object:IsA("Bone") then
				Object.Transform = CFrame.new()
			end
			for _, Child in Object:GetChildren() do
				recurResetJoint(Child)
			end
		end
		
		recurResetJoint(Object)
	end
end

function Module.FindDefaultMoodAnimationId(Object)
	local Animate = Object:FindFirstChild("Animate")
	
	if not Animate then
		return nil
	end
	local Mood = Animate:FindFirstChild("mood")
	
	if Mood then
		local Animation = Mood:FindFirstChildOfClass("Animation")
		
		return if Animation and Animation.AnimationId ~= "" then Animation.AnimationId else nil
	else
		return nil
	end
end

local function loadKeyframesForPoseR15(p8, OriginalAnimationAssetId, AnimationAssetIdOrUrl, p9, p10)
	-- upvalues: EmoteUtilityRetargetPoses (copy), loadCanonicalR15Rig (copy), getMainThumbnailKeyframe (copy), getToolKeyframes (copy), EmoteUtilityDefaultMoodFromCharacter (copy), EmoteUtilityMoodOverride (copy), getControlNames (copy), Module (copy), getAnimationAndIsIdle (copy), getThumbnailKeyframeFromAnimationOrUrl (copy), getAnimationClipByAssetId (copy)
	local Data = { originalAnimationAssetId = OriginalAnimationAssetId }
	local NoP113 = not p10
	
	if EmoteUtilityRetargetPoses then
		local Success, Result = pcall(function(): boolean
			return game.GetService(game, "ThumbnailGenerator") ~= nil
		end)
		
		if Success and Result then
			loadCanonicalR15Rig()
		end
	end
	local MainThumbnailKeyframe, MainThumbnailKeyframe2, MainThumbnailKeyframe3, MainThumbnailKeyframe4 = getMainThumbnailKeyframe(p8, OriginalAnimationAssetId, not p9, NoP113)
	local SuggestedKeyframeFromTool = nil
	local DefaultToolKeyframe = nil
	local SuggestedToolSourceRig = nil
	local DefaultToolSourceRig = nil
	
	if not p10 and MainThumbnailKeyframe then
		SuggestedKeyframeFromTool, DefaultToolKeyframe, SuggestedToolSourceRig, DefaultToolSourceRig = getToolKeyframes(p8, MainThumbnailKeyframe2)
	end
	local ThumbnailKeyframe = nil
	local AnimationRigData = nil
	local Flag = false
	
	if EmoteUtilityDefaultMoodFromCharacter or AnimationAssetIdOrUrl and AnimationAssetIdOrUrl ~= 0 then
		if EmoteUtilityMoodOverride then
			Flag = true
			Data.moodSkippedControls = if MainThumbnailKeyframe2 and MainThumbnailKeyframe then getControlNames(MainThumbnailKeyframe) else nil
		elseif OriginalAnimationAssetId == nil then
			Flag = true
		elseif not Module.PoseKeyframeHasFaceAnimation(MainThumbnailKeyframe) then
			Flag = true
		end
	end
	if Flag then
		if EmoteUtilityDefaultMoodFromCharacter then
			if AnimationAssetIdOrUrl and AnimationAssetIdOrUrl ~= 0 then
				local v4 = nil
				local v5 = nil
				if AnimationAssetIdOrUrl then
					assert(AnimationAssetIdOrUrl, "moodAssetId is non-nil. Silence type checker.")
					local AnimationAndIsIdle, _ = getAnimationAndIsIdle(AnimationAssetIdOrUrl)
					
					if AnimationAndIsIdle == nil then
						v4 = nil
						v5 = nil
					else
						assert(AnimationAndIsIdle, "animation is non-nil. Silence type checker.")
						v4, v267 = getThumbnailKeyframeFromAnimationOrUrl(AnimationAndIsIdle, 0)
					end
				else
					v4 = nil
					v5 = nil
				end
				ThumbnailKeyframe = v4
				AnimationRigData = v5
			end
			if not ThumbnailKeyframe then
				local DefaultMoodAnimationId = Module.FindDefaultMoodAnimationId(p8)
				
				if DefaultMoodAnimationId then
					local AnimationClipByAssetId = getAnimationClipByAssetId(DefaultMoodAnimationId)
					
					if AnimationClipByAssetId and AnimationClipByAssetId:IsA("KeyframeSequence") then
						ThumbnailKeyframe = Module.GetThumbnailKeyframe(nil, AnimationClipByAssetId, 0)
						AnimationRigData = AnimationClipByAssetId:FindFirstChildOfClass("AnimationRigData")
					end
				end
			end
		else
			local v6 = nil
			local v7 = nil
			if AnimationAssetIdOrUrl then
				assert(AnimationAssetIdOrUrl, "moodAssetId is non-nil. Silence type checker.")
				local AnimationAndIsIdle1, _ = getAnimationAndIsIdle(AnimationAssetIdOrUrl)
				
				if AnimationAndIsIdle1 == nil then
					v7 = nil
					v6 = nil
				else
					assert(AnimationAndIsIdle1, "animation is non-nil. Silence type checker.")
					v7, v273 = getThumbnailKeyframeFromAnimationOrUrl(AnimationAndIsIdle1, 0)
				end
			else
				v7 = nil
				v6 = nil
			end
			ThumbnailKeyframe = v7
			AnimationRigData = v6
		end
	end
	Data.poseKeyframe = MainThumbnailKeyframe
	Data.moodKeyframe = ThumbnailKeyframe
	Data.defaultToolKeyframe = DefaultToolKeyframe
	Data.suggestedKeyframeFromTool = SuggestedKeyframeFromTool
	Data.finalAnimationAssetIdOrUrl = MainThumbnailKeyframe3
	Data.poseSourceRig = MainThumbnailKeyframe4
	Data.moodSourceRig = AnimationRigData
	Data.defaultToolSourceRig = DefaultToolSourceRig
	Data.suggestedToolSourceRig = SuggestedToolSourceRig
	
	return Data
end

function Module.LoadKeyframesForPose(Object, OriginalAnimationAssetId: number, AnimationAssetIdOrUrl, p8, p9)
	-- upvalues: loadKeyframesForPoseR15 (copy)
	assert(Object, "character should be non-nil")
	
	if OriginalAnimationAssetId ~= nil then
		assert(typeof(OriginalAnimationAssetId) == "number", "EmoteUtility.LoadKeyframesForPose expects animationAssetId to be a number or nil")
		assert(OriginalAnimationAssetId > 0, "EmoteUtility.LoadKeyframesForPose expects animationAssetId to be a real asset ID (positive number)")
	end
	if AnimationAssetIdOrUrl ~= nil then
		assert(typeof(AnimationAssetIdOrUrl) == "number", "EmoteUtility.LoadKeyframesForPose expects moodAssetId to be a number or nil")
	end
	local Humanoid = Object:FindFirstChildOfClass("Humanoid")
	
	if Humanoid then
		assert(Humanoid, "humanoid should be non-nil. Silence type checker.")
		
		return if Humanoid.RigType == Enum.HumanoidRigType.R15 then loadKeyframesForPoseR15(Object, OriginalAnimationAssetId, AnimationAssetIdOrUrl, p8, p9) else { originalAnimationAssetId = OriginalAnimationAssetId }
	else
		return nil
	end
end

function Module.ApplyKeyframesForPose(Object, KeyframesForPose)
	-- upvalues: Module (copy), T (ref), EmoteUtilityRetargetPoses (copy), restsArmsDown (copy), getToolBodyLayersInPriorityOrder (copy), applyKeyframesRetargeted (copy), attachToolToCharacter (copy), applyR15KeyframeWithTool (copy), applyKeyframeInner (copy), applyKeyframeControls (copy)
	assert(Object, "character should be non-nil")
	
	if not KeyframesForPose then return end
	assert(KeyframesForPose, "keyframesForPose should be non-nil. Silence type checker.")
	local Humanoid = Object:FindFirstChildOfClass("Humanoid")
	
	if not Humanoid then return end
	assert(Humanoid, "humanoid should be non-nil. Silence type checker.")
	Module.SetPlayerCharacterNeutralPose(Object)
	T = {}
	local Tool = Object:FindFirstChildOfClass("Tool")
	local v4 = false
	local EmoteUtilityRetargetPoses1: boolean = EmoteUtilityRetargetPoses
	
	if EmoteUtilityRetargetPoses1 then
		EmoteUtilityRetargetPoses1 = false
		
		if Humanoid.RigType == Enum.HumanoidRigType.R15 then
			local Success, Result = pcall(function(): boolean
				return game.GetService(game, "ThumbnailGenerator") ~= nil
			end)
			EmoteUtilityRetargetPoses1 = Success and Result and (not restsArmsDown(Object) or Tool ~= nil and (KeyframesForPose.suggestedKeyframeFromTool ~= nil and KeyframesForPose.suggestedToolSourceRig ~= nil))
		end
	end
	if EmoteUtilityRetargetPoses1 then
		local ToolBodyLayersInPriorityOrder = if Tool then getToolBodyLayersInPriorityOrder(KeyframesForPose) else {}
		
		if not Tool and KeyframesForPose.poseKeyframe then
			table.insert(ToolBodyLayersInPriorityOrder, {
				keyframe = KeyframesForPose.poseKeyframe,
				sourceRig = KeyframesForPose.poseSourceRig
			})
		end
		if KeyframesForPose.moodKeyframe then
			table.insert(ToolBodyLayersInPriorityOrder, {
				keyframe = KeyframesForPose.moodKeyframe,
				sourceRig = KeyframesForPose.moodSourceRig
			})
		end
		v4 = applyKeyframesRetargeted(Object, Humanoid, ToolBodyLayersInPriorityOrder)
		
		if v4 and Tool then
			attachToolToCharacter(Object, Humanoid, Tool)
		end
	end
	if Humanoid.RigType == Enum.HumanoidRigType.R15 and not v4 then
		if Tool then
			applyR15KeyframeWithTool(Object, Humanoid, Tool, KeyframesForPose)
		else
			applyKeyframeInner(Object, KeyframesForPose.poseKeyframe)
		end
	elseif Humanoid.RigType ~= Enum.HumanoidRigType.R15 then
		Module.AdjustArmOnR6ForTool(Object)
	end
	if Humanoid.RigType == Enum.HumanoidRigType.R15 then
		if v4 then
			applyKeyframeControls(Object, KeyframesForPose.moodKeyframe, KeyframesForPose.moodSkippedControls)
		else
			applyKeyframeInner(Object, KeyframesForPose.moodKeyframe, KeyframesForPose.moodSkippedControls)
		end
	end
	T = {}
	local Success1, Result1 = pcall(function(): boolean
		return game.GetService(game, "ThumbnailGenerator") ~= nil
	end)
	
	if Success1 and Result1 then
		Module.ForceAnimationToStep(Object)
	end
end

function Module.SetPlayerCharacterPoseWithMoodFallback(Object, OriginalAnimationAssetId, p8, p9, p10)
	-- upvalues: Module (copy), EmoteUtilityReportPoseAnimationDownloadFailure (copy)
	local Humanoid = Object:FindFirstChildOfClass("Humanoid")
	
	if not Humanoid then return end
	assert(Humanoid, "humanoid should be non-nil.  Silence type checker.")
	local KeyframesForPose = Module.LoadKeyframesForPose(Object, OriginalAnimationAssetId, p8, p9, p10)
	Module.ApplyKeyframesForPose(Object, KeyframesForPose)
	
	return if EmoteUtilityReportPoseAnimationDownloadFailure and KeyframesForPose and (Humanoid.RigType == Enum.HumanoidRigType.R15 and OriginalAnimationAssetId ~= nil and KeyframesForPose.poseKeyframe == nil) then "Failed to download requested pose animation" else nil
end

function Module.ThumbnailZoomExtents(Model: Model, p8: number, X, p9, p10: number): CFrame
	-- upvalues: getCameraOffset (copy)
	local ModelCFrame = Model:GetModelCFrame()
	local LookVector = ModelCFrame.LookVector
	local HumanoidRootPart = Model:FindFirstChild("HumanoidRootPart")
	
	if HumanoidRootPart then
		LookVector = HumanoidRootPart.CFrame.LookVector
	end
	local _CFrame = CFrame.new(ModelCFrame.Position + LookVector * 5, ModelCFrame.Position)
	local NewPosition = ModelCFrame.Position + Vector3.new(X, -p9, 0)
	local ExtentsSize = Model:GetExtentsSize()
	
	return _CFrame - _CFrame.Position + NewPosition + LookVector * (getCameraOffset(p8, ExtentsSize) * (1 / p10))
end

return Module