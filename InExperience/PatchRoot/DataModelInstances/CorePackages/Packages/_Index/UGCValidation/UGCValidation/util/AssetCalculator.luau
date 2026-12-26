-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.3ms ]]

local Parent = script.Parent.Parent
local CryoModule = require(Parent.Parent.Cryo)
local ConstantsInterfaceModule = require(Parent.ConstantsInterface)
local _ = require(Parent.util.Types)
local CanBeNormalizedModule = require(Parent.util.canBeNormalized)
local GetPartNamesInHierarchyOrderModule = require(Parent.util.getPartNamesInHierarchyOrder)
local AssetTraversalUtilsModule = require(Parent.util.AssetTraversalUtils)
local GetMeshScalesModule = require(Parent.util.getMeshScales)
local R15plusUtilsModule = require(Parent.util.R15plusUtils)
local GetAttachmentCFrameInPartSpaceModule = require(Parent.util.getAttachmentCFrameInPartSpace)
local LowerTorso = {
	root = "LowerTorso",
	children = {
		UpperTorso = {
			children = {
				Head = AssetTraversalUtilsModule.assetHierarchy[Enum.AssetType.DynamicHead],
				LeftUpperArm = AssetTraversalUtilsModule.assetHierarchy[Enum.AssetType.LeftArm],
				RightUpperArm = AssetTraversalUtilsModule.assetHierarchy[Enum.AssetType.RightArm]
			}
		},
		LeftUpperLeg = AssetTraversalUtilsModule.assetHierarchy[Enum.AssetType.LeftLeg],
		RightUpperLeg = AssetTraversalUtilsModule.assetHierarchy[Enum.AssetType.RightLeg]
	}
}
local Data = {
	root = "HumanoidRootPart",
	children = { LowerTorso = LowerTorso }
}

local function calculateCFrame(Position, Position1): CFrame?
	-- upvalues: CanBeNormalizedModule (copy)
	local PositionDelta = Position - Position1
	
	if not CanBeNormalizedModule(PositionDelta) then return end
	local Direction = PositionDelta.Unit
	local Direction1 = Direction:Cross(Vector3.new(0, 0, 1)).Unit
	
	if not CanBeNormalizedModule(Direction1) then
		Direction1 = Direction:Cross(if Direction.Z < 0 then Vector3.new(0, 1, 0) else Vector3.new(-0, -1, -0)).Unit
	end
	return CFrame.fromMatrix(Position, Direction1, Direction, Direction1:Cross(Direction).Unit)
end

local function calculatePartTransformInHierarchy(Object, p1, Scale, Callback, p2)
	-- upvalues: ConstantsInterfaceModule (copy), R15plusUtilsModule (copy), GetAttachmentCFrameInPartSpaceModule (copy)
	local _CFrame = if p2 and p2[Object.Name] then p2[Object.Name] else CFrame.new()
	
	if p1 then
		local CallbackResult = Callback(p1)
		assert(CallbackResult)
		local RigAttachmentToParent = ConstantsInterfaceModule.getRigAttachmentToParent(nil, Object.Name)
		local RigAttachmentToParent1 = CallbackResult:FindFirstChild(RigAttachmentToParent, R15plusUtilsModule.checkFlagEnabledForAllowHrd())
		assert(RigAttachmentToParent1)
		local RigAttachmentToParent2 = Object:FindFirstChild(RigAttachmentToParent, R15plusUtilsModule.checkFlagEnabledForAllowHrd())
		assert(RigAttachmentToParent2)
		
		return Scale * GetAttachmentCFrameInPartSpaceModule(RigAttachmentToParent1) * _CFrame * GetAttachmentCFrameInPartSpaceModule(RigAttachmentToParent2):Inverse()
	else
		return _CFrame
	end
end

local function calculateHierarchyTransforms(AssetHierarchyEntry, Callback, p1)
	-- upvalues: calculatePartTransformInHierarchy (copy)
	local T = {}
	
	local function calculateAllTransformsInternal(Root, p2, p3, p4)
		-- upvalues: Callback (copy), calculatePartTransformInHierarchy (upval), p1 (copy), T (copy), calculateAllTransformsInternal (copy)
		local CallbackResult = Callback(Root)
		assert(CallbackResult)
		local PartTransformInHierarchy = calculatePartTransformInHierarchy(CallbackResult, p2, p4, Callback, p1)
		T[CallbackResult.Name] = PartTransformInHierarchy
		
		if not p3.children then return end
		for i, Child in p3.children do
			calculateAllTransformsInternal(i, Root, Child, PartTransformInHierarchy)
		end
	end
	
	calculateAllTransformsInternal(AssetHierarchyEntry.root, nil, AssetHierarchyEntry, CFrame.new())
	
	return T
end

local function calculateLocalSpaceTransform(PartCFrameFromRigAttachments, p2): CFrame --[[ Line: 140 | Recovered 2 calls inlined by the compiler ]]
	local ScaledInverted = PartCFrameFromRigAttachments.Rotation:Inverse() * p2.Rotation
	
	return CFrame.new(PartCFrameFromRigAttachments.Rotation:Inverse() * (p2.Position - PartCFrameFromRigAttachments.Position)) * ScaledInverted
end

local function calculateAssetCFrameFromPartsCFrames(AssetType, AllTransformsForAsset)
	-- upvalues: GetPartNamesInHierarchyOrderModule (copy), calculateCFrame (copy)
	local PartNamesInHierarchyOrderModule = GetPartNamesInHierarchyOrderModule(AssetType)
	
	return calculateCFrame(AllTransformsForAsset[PartNamesInHierarchyOrderModule[1]].Position, AllTransformsForAsset[PartNamesInHierarchyOrderModule[3]].Position)
end

local function assertTypesToOrient(AssetType) --[[ Line: 158 | Recovered 2 calls inlined by the compiler ]]
	assert(AssetType == Enum.AssetType.LeftArm or (AssetType == Enum.AssetType.RightArm or (AssetType == Enum.AssetType.LeftLeg or AssetType == Enum.AssetType.RightLeg)))
end

local function getAttachmentCFrame(Object, RigAttachmentToParent, Scale) --[[ Line: 167 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: R15plusUtilsModule (copy), GetAttachmentCFrameInPartSpaceModule (copy)
	local RigAttachmentToParent1 = Object:FindFirstChild(RigAttachmentToParent, R15plusUtilsModule.checkFlagEnabledForAllowHrd())
	assert(RigAttachmentToParent1)
	
	return Scale * GetAttachmentCFrameInPartSpaceModule(RigAttachmentToParent1)
end

local Module = {
	calculatePartCFrameFromRigAttachments = function(AssetType, p2, p3)
		-- upvalues: ConstantsInterfaceModule (copy), R15plusUtilsModule (copy), GetAttachmentCFrameInPartSpaceModule (copy), AssetTraversalUtilsModule (copy), calculateCFrame (copy), assertTypesToOrient (copy), getAttachmentCFrame (copy)
		assertTypesToOrient(AssetType)
		local RigAttachmentToParent = ConstantsInterfaceModule.getRigAttachmentToParent(AssetType, p2.Name)
		
		if RigAttachmentToParent == "" then return end
		local AttachmentCFrame = getAttachmentCFrame(p2, RigAttachmentToParent, p3)
		local AssetRigChild = AssetTraversalUtilsModule.getAssetRigChild(AssetType, p2.Name)
		
		if not AssetRigChild then return end
		local AttachmentCFrame1 = getAttachmentCFrame(p2, ConstantsInterfaceModule.getRigAttachmentToParent(AssetType, AssetRigChild), p3)
		
		return calculateCFrame(AttachmentCFrame.Position, AttachmentCFrame1.Position)
	end
}

function Module.calculateStraightenedLimb(AssetType, AllTransformsForAsset, Callback)
	-- upvalues: CryoModule (copy), GetPartNamesInHierarchyOrderModule (copy), AssetTraversalUtilsModule (copy), Module (copy), ConstantsInterfaceModule (copy), R15plusUtilsModule (copy), GetAttachmentCFrameInPartSpaceModule (copy), assertTypesToOrient (copy), calculateLocalSpaceTransform (copy), getAttachmentCFrame (copy)
	assertTypesToOrient(AssetType)
	local JoinResult = CryoModule.Dictionary.join(AllTransformsForAsset)
	local Position = nil
	local _CFrame = CFrame.new()
	
	for _, Value in GetPartNamesInHierarchyOrderModule(AssetType) do
		local CallbackResult = Callback(Value)
		local PartCFrameFromRigAttachments = _CFrame
		local AssetRigChild = AssetTraversalUtilsModule.getAssetRigChild(AssetType, Value)
		local NoAssetRigChild = AssetRigChild == nil
		
		if not NoAssetRigChild then
			PartCFrameFromRigAttachments = Module.calculatePartCFrameFromRigAttachments(AssetType, CallbackResult, AllTransformsForAsset[Value]) or PartCFrameFromRigAttachments
		end
		local AllTransformsForAssetEntry = AllTransformsForAsset[Value]
		JoinResult[Value] = calculateLocalSpaceTransform(PartCFrameFromRigAttachments, AllTransformsForAssetEntry)
		
		if Position then
			local JoinResultEntry = JoinResult[Value]
			local PositionDelta = Position - getAttachmentCFrame(CallbackResult, ConstantsInterfaceModule.getRigAttachmentToParent(AssetType, Value), JoinResultEntry).Position
			JoinResult[Value] = CFrame.new(JoinResult[Value].Position + PositionDelta) * JoinResult[Value].Rotation
		end
		if not NoAssetRigChild then
			_CFrame = PartCFrameFromRigAttachments
			local JoinResultEntry = JoinResult[Value]
			Position = getAttachmentCFrame(CallbackResult, ConstantsInterfaceModule.getRigAttachmentToParent(AssetType, AssetRigChild), JoinResultEntry).Position
		end
	end
	return JoinResult
end

function Module.calculateAssetCFrame(AssetType, p2)
	-- upvalues: Module (copy), calculateAssetCFrameFromPartsCFrames (copy)
	local AllTransformsForAsset = Module.calculateAllTransformsForAsset(AssetType, p2)
	
	if Enum.AssetType.DynamicHead == AssetType then
		return AllTransformsForAsset.Head
	elseif Enum.AssetType.Torso == AssetType then
		return AllTransformsForAsset.LowerTorso
	else
		return calculateAssetCFrameFromPartsCFrames(AssetType, AllTransformsForAsset)
	end
end

function Module.calculateAllTransformsForAsset(AssetType, Object)
	-- upvalues: calculateHierarchyTransforms (copy), AssetTraversalUtilsModule (copy)
	return if Enum.AssetType.DynamicHead == AssetType then { Head = CFrame.new() } else calculateHierarchyTransforms(AssetTraversalUtilsModule.assetHierarchy[AssetType], function(ChildName)
		-- upvalues: Object (copy)
		return (Object:FindFirstChild(ChildName))
	end)
end

function Module.calculateAllTransformsForFullBody(p2, p3)
	-- upvalues: Data (copy), LowerTorso (copy), calculateHierarchyTransforms (copy)
	return (calculateHierarchyTransforms(if p3 then Data else LowerTorso, function(p4)
		-- upvalues: p2 (copy)
		return p2[p4]
	end, p3))
end

function Module.calculatePartsLocalToAsset(AssetType, p2)
	-- upvalues: GetPartNamesInHierarchyOrderModule (copy), calculateCFrame (copy), calculateLocalSpaceTransform (copy)
	assert(AssetType == Enum.AssetType.LeftArm or (AssetType == Enum.AssetType.RightArm or (AssetType == Enum.AssetType.LeftLeg or AssetType == Enum.AssetType.RightLeg)))
	local PartNamesInHierarchyOrderModule = GetPartNamesInHierarchyOrderModule(AssetType)
	local CalculateCFrameResult = calculateCFrame(p2[PartNamesInHierarchyOrderModule[1]].Position, p2[PartNamesInHierarchyOrderModule[3]].Position)
	local T = {}
	
	for _, Value in GetPartNamesInHierarchyOrderModule(AssetType) do
		local LocalSpaceTransform = nil
		if CalculateCFrameResult then
			local v1 = p2[Value]
			LocalSpaceTransform = calculateLocalSpaceTransform(CalculateCFrameResult, v1)
		else
			LocalSpaceTransform = p2[Value]
		end
		T[Value] = LocalSpaceTransform
	end
	return T
end

function Module.getBodyPartsToParents()
	-- upvalues: LowerTorso (copy)
	local T = {}
	
	local function calculateAllTransformsInternal(Key, Key1, p3)
		-- upvalues: T (copy), calculateAllTransformsInternal (copy)
		T[Key] = Key1 or "HumanoidRootPart"
		
		if not p3.children then return end
		for i, Child in p3.children do
			calculateAllTransformsInternal(i, Key, Child)
		end
	end
	
	local Root = LowerTorso.root
	T[Root] = "HumanoidRootPart"
	
	if not LowerTorso.children then
		return T
	end
	for i, Child in LowerTorso.children do
		calculateAllTransformsInternal(i, Root, Child)
	end
	return T
end

function Module.getAssetMeshesValidationSpaceTransforms(Object, p4)
	-- upvalues: Module (copy), GetMeshScalesModule (copy)
	local AssetTypeEnum = p4.assetTypeEnum
	assert(AssetTypeEnum)
	local Names = {}
	
	if AssetTypeEnum == Enum.AssetType.DynamicHead then
		table.insert(Names, Object.Name)
	else
		for _, Part in Object:GetChildren() do
			if Part:IsA("MeshPart") then
				table.insert(Names, Part.Name)
			end
		end
	end
	local AllTransformsForAsset = Module.calculateAllTransformsForAsset(AssetTypeEnum, Object)
	
	local function findMeshHandle(ChildName)
		-- upvalues: AssetTypeEnum (copy), Object (copy)
		return if AssetTypeEnum == Enum.AssetType.DynamicHead then Object else Object:FindFirstChild(ChildName)
	end
	
	if AssetTypeEnum ~= Enum.AssetType.DynamicHead and AssetTypeEnum ~= Enum.AssetType.Torso then
		for i, Value in Module.calculateStraightenedLimb(AssetTypeEnum, AllTransformsForAsset, findMeshHandle) do
			AllTransformsForAsset[i] = Value
		end
	end
	local MeshScalesModule = GetMeshScalesModule(Names, findMeshHandle, p4)
	local T = {}
	
	for _, Name in Names do
		T[Name] = {
			CFrame = AllTransformsForAsset[Name],
			scale = MeshScalesModule[Name]
		}
	end
	return T
end

return Module