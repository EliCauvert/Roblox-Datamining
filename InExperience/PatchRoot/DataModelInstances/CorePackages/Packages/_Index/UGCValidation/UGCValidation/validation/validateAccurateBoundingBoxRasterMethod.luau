-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 13.0ms ]]

local AssetService = game:GetService("AssetService")
local Parent = script.Parent.Parent
local AnalyticsModule = require(Parent.Analytics)
local BodyAssetMasksRendererModule = require(Parent.util.bodyAssetMasksRenderer)
local NelderMeadModule = require(Parent.util.nelderMead)
local SummedAreaTableModule = require(Parent.util.SummedAreaTable)
local FailureReasonsAccumulatorModule = require(Parent.util.FailureReasonsAccumulator)
local AssetCalculatorModule = require(Parent.util.AssetCalculator)
local GetEditableMeshFromContextModule = require(Parent.util.getEditableMeshFromContext)
local GetMeshVertsModule = require(Parent.util.getMeshVerts)
local GetAttachmentCFrameInPartSpaceModule = require(Parent.util.getAttachmentCFrameInPartSpace)
local _ = require(Parent.util.Types)
local FloatVectorModule = require(Parent.util.FloatVector)
local ExtentsModule = require(Parent.util.Extents)
local TryYieldModule = require(Parent.util.tryYield)
local ValidateAccurateBoundingBoxFlagsModule = require(Parent.flags.validateAccurateBoundingBoxFlags)
local GetFFlagUGCValidateTinyTrianglesIntersectFixModule = require(Parent.flags.getFFlagUGCValidateTinyTrianglesIntersectFix)

local function getHeadNeckAttachmentMeshLocalPosition(Object) --[[ Line: 39 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GetAttachmentCFrameInPartSpaceModule (copy)
	local NeckRigAttachment = Object:FindFirstChild("NeckRigAttachment", true)
	
	return if NeckRigAttachment then GetAttachmentCFrameInPartSpaceModule(NeckRigAttachment).Position / (Object.Size / Object.MeshSize) else nil
end

local function projectMeshLocalPointToImageRow(Scale, p1): number
	local ViewSpaceBounds = p1.viewSpaceBounds
	
	return (((p1.view:Inverse() * Scale).Y - (ViewSpaceBounds.max.Y + ViewSpaceBounds.min.Y) / 2) / ((ViewSpaceBounds.max.Y - ViewSpaceBounds.min.Y) / 2) * -0.5 + 0.5) * (p1.mask.Size.Y - 1)
end

local function cloneMaskZeroedBelowRow(Mask, Value: number)
	-- upvalues: AssetService (copy)
	local Size = Mask.Size
	local X = Size.X
	local Y: number = Size.Y
	local PixelsBuffer = Mask:ReadPixelsBuffer(Vector2.zero, Size)
	local Largest = math.max(0, (math.min(Y, math.floor(Value) + 1)))
	
	if Largest < Y then
		buffer.fill(PixelsBuffer, Largest * X * 4, 0, (Y - Largest) * X * 4)
	end
	local EditableImage = AssetService:CreateEditableImage({ Size = Size })
	EditableImage:WritePixelsBuffer(Vector2.zero, Size, PixelsBuffer)
	
	return EditableImage
end

local function sampleAreaTable(NewResult, X, X1, Y, Y1) --[[ Line: 89 | Recovered 1 call inlined by the compiler ]]
	local ScaledVector = Vector2.new(X, Y) * NewResult.size
	
	return (NewResult:GetAreaDensityContinuous(ScaledVector, Vector2.new(X1, Y1) * NewResult.size - ScaledVector))
end

local function shrinkBounds(SimplexEntry, Callback, Size)
	-- upvalues: FloatVectorModule (copy)
	local function v41(A: number): number --[[ Line: 102 | Recovered 1 call inlined by the compiler ]]
		return if A % 2 == 0 then A - 1 else A + 1
	end
	
	for i = 1, 4 do
		local SimplexEntry1 = SimplexEntry[v41(i)]
		local v1 = 1 / Size[if i < 3 then "X" else "Y"]
		local NewFloatVector = FloatVectorModule.new(SimplexEntry)
		local CallbackResult = Callback(SimplexEntry)
		local SimplexEntry2 = SimplexEntry[i]
		while v1 <= math.abs(SimplexEntry2 - SimplexEntry1) do
			local SimplexEntryRatio = (SimplexEntry2 + SimplexEntry1) / 2
			NewFloatVector[i] = SimplexEntryRatio
			local CallbackResult1 = Callback(NewFloatVector)
			
			if CallbackResult1 < CallbackResult then
				NewFloatVector[i] = SimplexEntryRatio + (SimplexEntry1 - SimplexEntryRatio) * 0.01
				
				if Callback(NewFloatVector) - CallbackResult1 > 0 then
					SimplexEntry1 = SimplexEntry2
				end
				SimplexEntry2 = SimplexEntryRatio
				CallbackResult = CallbackResult1
			else
				SimplexEntry1 = SimplexEntryRatio
			end
		end
		SimplexEntry[i] = SimplexEntry2
	end
end

local function createSimplex(NewResult, A)
	-- upvalues: FloatVectorModule (copy)
	local NewNewResults = {}
	table.insert(NewNewResults, NewResult)
	table.insert(NewNewResults, NewResult + FloatVectorModule.new(A, 0, 0, 0))
	table.insert(NewNewResults, NewResult + FloatVectorModule.new(0, A, 0, 0))
	table.insert(NewNewResults, NewResult + FloatVectorModule.new(0, 0, A, 0))
	table.insert(NewNewResults, NewResult + FloatVectorModule.new(0, 0, 0, A))
	
	return NewNewResults
end

local function calculateMinimumBoundsForView(p1, p2)
	-- upvalues: FloatVectorModule (copy), createSimplex (copy), SummedAreaTableModule (copy), ValidateAccurateBoundingBoxFlagsModule (copy), NelderMeadModule (copy), TryYieldModule (copy), shrinkBounds (copy), sampleAreaTable (copy)
	local Simplex = createSimplex(FloatVectorModule.new(0, 1, 0, 1), 0.9)
	local Mask = p1.mask
	local Size = Mask.Size
	local NewSummedAreaTable = SummedAreaTableModule.new(Size, function(p3): number
		return if p3.R > 0 or p3.G > 0 or p3.B > 0 then 1 else 0
	end)
	NewSummedAreaTable:BuildSummedAreaTable(Mask)
	local AreaDensity: number = NewSummedAreaTable:GetAreaDensity(Vector2.zero, Size)
	
	if AreaDensity <= 0 then
		return false, {
			string.format("%s asset not visible from the %s, cannot determine quality of asset bounding box", p2.assetTypeEnum.Name, p1.viewId)
		}
	else
		local TargetPercentageResult = ValidateAccurateBoundingBoxFlagsModule.targetPercentage()
		local PercentageWeightResult = ValidateAccurateBoundingBoxFlagsModule.percentageWeight()
		
		local function v57(Entry)
			-- upvalues: NewSummedAreaTable (copy), AreaDensity (copy), TargetPercentageResult (copy), PercentageWeightResult (copy), sampleAreaTable (upval)
			assert(Entry:getSize() == 4)
			local v2 = 0
			
			if Entry[1] <= Entry[2] and Entry[3] <= Entry[4] then
				local Entry1 = Entry[2]
				local Entry2 = Entry[4]
				v2 = sampleAreaTable(NewSummedAreaTable, Entry[1], Entry1, Entry[3], Entry2)
			end
			local ScaledAbsoluteAreaDensity = math.abs(v2 / AreaDensity * 100 - TargetPercentageResult) * PercentageWeightResult
			local _Vector2 = Vector2.new(Entry[2] - Entry[1], Entry[4] - Entry[3])
			
			return ScaledAbsoluteAreaDensity + (_Vector2.X + _Vector2.Y)
		end
		
		local MaxIterationsResult = ValidateAccurateBoundingBoxFlagsModule.maxIterations()
		local _Vector2 = Vector2.new(1 / Size.X, 1 / Size.Y)
		local ConvergedLengthResult = ValidateAccurateBoundingBoxFlagsModule.convergedLength()
		local ScaledMagnitude = _Vector2.Magnitude * ConvergedLengthResult
		local NewNelderMead = NelderMeadModule.new(Simplex, v57, function(p3, p4): boolean
			-- upvalues: MaxIterationsResult (copy), NelderMeadModule (upval), ScaledMagnitude (copy), TryYieldModule (upval), p2 (copy)
			if MaxIterationsResult <= p4 then
				return true
			elseif NelderMeadModule.calculateMaxLengthBetweenVertices(p3) <= ScaledMagnitude then
				return true
			else
				TryYieldModule(p2)
				
				return false
			end
		end)
		NewNelderMead:evaluate()
		local SimplexEntry = NewNelderMead.simplex[1]
		shrinkBounds(SimplexEntry, v57, Size)
		
		return true, (FloatVectorModule.new(math.clamp(SimplexEntry[1], 0, 1), math.clamp(SimplexEntry[2], 0, 1), math.clamp(SimplexEntry[3], 0, 1), (math.clamp(SimplexEntry[4], 0, 1))))
	end
end

local function transformIsAlignedWithAxis(CF, Vector): boolean --[[ Line: 242 | Recovered 3 calls inlined by the compiler ]]
	return if Vector:FuzzyEq(CF.XVector:Abs()) then true elseif Vector:FuzzyEq(CF.YVector:Abs()) then true else false
end

local function alignedExtentsFromReprojectedPoint(Vector, CF)
	-- upvalues: ExtentsModule (copy), transformIsAlignedWithAxis (copy)
	local Vector1 = { X = -math.huge, Y = -math.huge, Z = -math.huge }
	local Vector4 = { X = math.huge, Y = math.huge, Z = math.huge }
	
	if transformIsAlignedWithAxis(CF, Vector3.new(1, 0, 0)) then
		Vector1.X = math.max(Vector1.X, Vector.X)
		Vector4.X = math.min(Vector4.X, Vector.X)
	end
	if transformIsAlignedWithAxis(CF, Vector3.new(0, 1, 0)) then
		Vector1.Y = math.max(Vector1.Y, Vector.Y)
		Vector4.Y = math.min(Vector4.Y, Vector.Y)
	end
	if transformIsAlignedWithAxis(CF, Vector3.new(0, 0, 1)) then
		Vector1.Z = math.max(Vector1.Z, Vector.Z)
		Vector4.Z = math.min(Vector4.Z, Vector.Z)
	end
	return ExtentsModule.fromMinMax(Vector3.new(Vector4.X, Vector4.Y, Vector4.Z), (Vector3.new(Vector1.X, Vector1.Y, Vector1.Z)))
end

local function calculateValidBounds(BodyAssetMasks, p1)
	-- upvalues: ExtentsModule (copy), GetFFlagUGCValidateTinyTrianglesIntersectFixModule (copy), calculateMinimumBoundsForView (copy), BodyAssetMasksRendererModule (copy), alignedExtentsFromReprojectedPoint (copy)
	local NewExtents = ExtentsModule.new()
	local T = if GetFFlagUGCValidateTinyTrianglesIntersectFixModule() then {} else nil
	local MinimumBoundsForView2 = nil
	
	for i, BodyAssetMask in BodyAssetMasks do
		local MinimumBoundsForView
		MinimumBoundsForView, MinimumBoundsForView2 = calculateMinimumBoundsForView(BodyAssetMask, p1)
		
		if not MinimumBoundsForView then
			return false, MinimumBoundsForView2
		end
		local _Vector2 = Vector2.new(MinimumBoundsForView2[2], MinimumBoundsForView2[3])
		local _Vector2_1 = Vector2.new(MinimumBoundsForView2[1], MinimumBoundsForView2[4])
		local ViewSpacePositionFromNormalized = BodyAssetMasksRendererModule.getViewSpacePositionFromNormalized(_Vector2, BodyAssetMask.viewSpaceBounds)
		local ScaledView = BodyAssetMask.view * ViewSpacePositionFromNormalized
		local ViewSpacePositionFromNormalized1 = BodyAssetMasksRendererModule.getViewSpacePositionFromNormalized(_Vector2_1, BodyAssetMask.viewSpaceBounds)
		local ScaledView1 = BodyAssetMask.view * ViewSpacePositionFromNormalized1
		local AlignedExtentsFromReprojectedPointResult = alignedExtentsFromReprojectedPoint(ScaledView, BodyAssetMask.view)
		local AlignedExtentsFromReprojectedPointResult1 = alignedExtentsFromReprojectedPoint(ScaledView1, BodyAssetMask.view)
		
		if GetFFlagUGCValidateTinyTrianglesIntersectFixModule() then
			local UnionExtentsResult = ExtentsModule.new():unionExtents(AlignedExtentsFromReprojectedPointResult):unionExtents(AlignedExtentsFromReprojectedPointResult1)
			local OpposingViewId = BodyAssetMasksRendererModule.opposingViewIds[i]
			
			if T[OpposingViewId] then
				T[OpposingViewId] = UnionExtentsResult:intersectExtents(T[OpposingViewId])
			else
				T[i] = UnionExtentsResult
			end
		else
			NewExtents = NewExtents:unionExtents(AlignedExtentsFromReprojectedPointResult):unionExtents(AlignedExtentsFromReprojectedPointResult1)
		end
	end
	if GetFFlagUGCValidateTinyTrianglesIntersectFixModule() then
		for _, Value in T do
			NewExtents = NewExtents:unionExtents(Value)
		end
		assert(NewExtents:isValid())
	end
	return true, NewExtents
end

local function worldSpacePositionFromPointInMeshPart(Scale, p2) --[[ Line: 336 | Recovered 1 call inlined by the compiler ]]
	return p2.CFrame * (Scale * (p2.Size / p2.MeshSize))
end

local function getHighestInflatingPointInEachAxis(p2, AssetMeshesValidationSpaceTransforms, EditableMeshes, Callback, p3)
	-- upvalues: GetMeshVertsModule (copy), worldSpacePositionFromPointInMeshPart (copy)
	local Config = {
		X = {
			positive = { inflationScale = 0, furthestPointWorldSpace = nil },
			negative = { inflationScale = 0, furthestPointWorldSpace = nil }
		},
		Y = {
			positive = { inflationScale = 0, furthestPointWorldSpace = nil },
			negative = { inflationScale = 0, furthestPointWorldSpace = nil }
		},
		Z = {
			positive = { inflationScale = 0, furthestPointWorldSpace = nil },
			negative = { inflationScale = 0, furthestPointWorldSpace = nil }
		}
	}
	local SizeResult = p2:size()
	local MeshVertsModule2 = nil
	
	for FullName, EditableMesh in EditableMeshes do
		local MeshVertsModule, MeshVertsModule3
		MeshVertsModule, MeshVertsModule2, MeshVertsModule3 = GetMeshVertsModule({ editableMesh = EditableMesh, fullName = FullName }, p3)
		
		if not MeshVertsModule then
			return false, MeshVertsModule2
		end
		local AssetMeshesValidationSpaceTransform = AssetMeshesValidationSpaceTransforms[FullName]
		
		for _, Value in MeshVertsModule3 do
			local ScaledScale = AssetMeshesValidationSpaceTransform.CFrame * (Value * AssetMeshesValidationSpaceTransform.scale)
			local CallbackResult = Callback(FullName)
			local WorldSpacePositionFromPointInMeshPartResult = worldSpacePositionFromPointInMeshPart(Value, CallbackResult)
			local ScaledScaleRatio = (ScaledScale - p2.max) / SizeResult
			local MinRatio = (p2.min - ScaledScale) / SizeResult
			
			for _, Value1 in { "X", "Y", "Z" } do
				local Setting = Config[Value1]
				local Positive = Setting.positive
				local ScaledScaleRatioEntry = ScaledScaleRatio[Value1]
				
				if Positive.inflationScale < ScaledScaleRatioEntry then
					Positive.furthestPointWorldSpace = WorldSpacePositionFromPointInMeshPartResult
					Positive.inflationScale = ScaledScaleRatioEntry
				end
				local Negative = Setting.negative
				local MinRatioEntry = MinRatio[Value1]
				
				if Negative.inflationScale < MinRatioEntry then
					Negative.furthestPointWorldSpace = WorldSpacePositionFromPointInMeshPartResult
					Negative.inflationScale = MinRatioEntry
				end
			end
		end
	end
	return true, Config
end

local function getBodyPartAssetEditableMeshes(Part: Part, p4)
	-- upvalues: GetEditableMeshFromContextModule (copy)
	local Parts = {}
	
	if Part:IsA("MeshPart") and p4.assetTypeEnum == Enum.AssetType.DynamicHead then
		table.insert(Parts, Part)
	else
		for _, Part1 in Part:GetChildren() do
			if Part1:IsA("MeshPart") then
				table.insert(Parts, Part1)
			end
		end
	end
	local T = {}
	local Formatted = nil
	
	for _, Part2 in Parts do
		local MeshId, MeshId2 = GetEditableMeshFromContextModule(Part2, "MeshId", p4)
		
		if not MeshId then
			Formatted = string.format("Failed to load mesh for MeshPart '%s'. Make sure mesh exists and try again.", Part2.Name)
			
			if not p4.isServer then
				return false, { Formatted }
			end
			error(Formatted)
		end
		T[Part2.Name] = MeshId2
	end
	return true, T
end

local function tryReportInflationError(p5, AssetTypeEnum)
	-- upvalues: FailureReasonsAccumulatorModule (copy), ValidateAccurateBoundingBoxFlagsModule (copy)
	local NewFailureReasonsAccumulator = FailureReasonsAccumulatorModule.new()
	local AssetTypeToAxisThreshold = ValidateAccurateBoundingBoxFlagsModule.AssetTypeToAxisThresholds[AssetTypeEnum]
	
	for _, Value in { "X", "Y", "Z" } do
		local v2 = p5[Value]
		local NewInflationScale = v2.negative.inflationScale + v2.positive.inflationScale
		local AssetTypeToAxisThresholdEntry: number = AssetTypeToAxisThreshold[Value]
		
		if AssetTypeToAxisThresholdEntry < NewInflationScale then
			local FurthestPointWorldSpaces = {}
			
			if AssetTypeToAxisThresholdEntry * 0.2 < v2.positive.inflationScale then
				table.insert(FurthestPointWorldSpaces, v2.positive.furthestPointWorldSpace)
			end
			if AssetTypeToAxisThresholdEntry * 0.2 < v2.negative.inflationScale then
				table.insert(FurthestPointWorldSpaces, v2.negative.furthestPointWorldSpace)
			end
			local Text = ""
			
			if #FurthestPointWorldSpaces > 0 then
				Text = " near " .. string.format("{%.4f, %.4f, %.4f}", FurthestPointWorldSpaces[1].X, FurthestPointWorldSpaces[1].Y, FurthestPointWorldSpaces[1].Z)
				
				if #FurthestPointWorldSpaces > 1 then
					Text ..= string.format(", and {%.4f, %.4f, %.4f}", FurthestPointWorldSpaces[2].X, FurthestPointWorldSpaces[2].Y, FurthestPointWorldSpaces[2].Z)
				end
			end
			NewFailureReasonsAccumulator:updateReasons(false, {
				string.format("Detected low visibility geometry%s that increases %s bounding box size by %.2f%% (threshold is %.2f%%) in the %s axis. Remove the geometry or increase its size so that it is more visible", Text, AssetTypeEnum.Name, NewInflationScale * 100, AssetTypeToAxisThresholdEntry * 100, Value)
			})
		end
	end
	return NewFailureReasonsAccumulator
end

local Map = nil
local Module = {
	getBoundsViewsForAssetType = function(AssetTypeEnum)
		-- upvalues: Map (ref), BodyAssetMasksRendererModule (copy)
		if not Map then
			local function _()
				-- upvalues: BodyAssetMasksRendererModule (upval)
				local T = {}
				
				for _, ViewId in BodyAssetMasksRendererModule.viewIds do
					T[ViewId] = true
				end
				return T
			end
			
			local T = {}
			
			for _, ViewId in BodyAssetMasksRendererModule.viewIds do
				T[ViewId] = true
			end
			T[BodyAssetMasksRendererModule.viewIds.Left] = false
			T[BodyAssetMasksRendererModule.viewIds.Bottom] = false
			local T1 = {}
			
			for _, ViewId1 in BodyAssetMasksRendererModule.viewIds do
				T1[ViewId1] = true
			end
			T1[BodyAssetMasksRendererModule.viewIds.Right] = false
			T1[BodyAssetMasksRendererModule.viewIds.Bottom] = false
			local T2 = {}
			
			for _, ViewId2 in BodyAssetMasksRendererModule.viewIds do
				T2[ViewId2] = true
			end
			T2[BodyAssetMasksRendererModule.viewIds.Left] = false
			T2[BodyAssetMasksRendererModule.viewIds.Bottom] = false
			local T3 = {}
			
			for _, ViewId3 in BodyAssetMasksRendererModule.viewIds do
				T3[ViewId3] = true
			end
			T3[BodyAssetMasksRendererModule.viewIds.Right] = false
			T3[BodyAssetMasksRendererModule.viewIds.Bottom] = false
			Map = {
				[Enum.AssetType.DynamicHead] = nil,
				[Enum.AssetType.Torso] = nil,
				[Enum.AssetType.LeftArm] = T,
				[Enum.AssetType.RightArm] = T1,
				[Enum.AssetType.LeftLeg] = T2,
				[Enum.AssetType.RightLeg] = T3
			}
		end
		return Map[AssetTypeEnum]
	end
}

function Module.validate(Part, p6, p7)
	-- upvalues: Module (copy), ValidateAccurateBoundingBoxFlagsModule (copy), GetAttachmentCFrameInPartSpaceModule (copy), BodyAssetMasksRendererModule (copy), projectMeshLocalPointToImageRow (copy), cloneMaskZeroedBelowRow (copy), calculateValidBounds (copy), AssetCalculatorModule (copy), getBodyPartAssetEditableMeshes (copy), getHighestInflatingPointInEachAxis (copy), tryReportInflationError (copy), AnalyticsModule (copy), getHeadNeckAttachmentMeshLocalPosition (copy)
	local AssetTypeEnum = p7.assetTypeEnum
	assert(AssetTypeEnum)
	
	local function findMeshHandle(ChildName)
		-- upvalues: AssetTypeEnum (copy), Part (copy)
		return if AssetTypeEnum == Enum.AssetType.DynamicHead then Part else Part:FindFirstChild(ChildName)
	end
	
	local BoundsViewsForAssetType = Module.getBoundsViewsForAssetType(AssetTypeEnum)
	local BodyAssetMasks = {}
	
	if BoundsViewsForAssetType then
		for i, Value in BoundsViewsForAssetType do
			if Value then
				assert(p6.bodyAssetMasks[i])
				BodyAssetMasks[i] = p6.bodyAssetMasks[i]
			end
		end
	else
		BodyAssetMasks = p6.bodyAssetMasks
	end
	local Masks = {}
	
	if AssetTypeEnum == Enum.AssetType.DynamicHead and ValidateAccurateBoundingBoxFlagsModule.neckAttachmentCrop() then
		local HeadNeckAttachmentMeshLocalPosition = getHeadNeckAttachmentMeshLocalPosition(Part)
		
		if HeadNeckAttachmentMeshLocalPosition then
			local NeckAttachmentCropMarginResult = ValidateAccurateBoundingBoxFlagsModule.neckAttachmentCropMargin()
			local T = {}
			
			for i, BodyAssetMask in BodyAssetMasks do
				if i ~= BodyAssetMasksRendererModule.viewIds.Top and i ~= BodyAssetMasksRendererModule.viewIds.Bottom then
					local Mask = BodyAssetMask.mask
					local CloneMaskZeroedBelowRowResult = cloneMaskZeroedBelowRow(Mask, projectMeshLocalPointToImageRow(HeadNeckAttachmentMeshLocalPosition, BodyAssetMask) + NeckAttachmentCropMarginResult * (Mask.Size.Y - 1) / 2)
					table.insert(Masks, CloneMaskZeroedBelowRowResult)
					T[i] = {
						mask = CloneMaskZeroedBelowRowResult,
						view = BodyAssetMask.view,
						viewSpaceBounds = BodyAssetMask.viewSpaceBounds,
						viewId = BodyAssetMask.viewId
					}
				else
					T[i] = BodyAssetMask
				end
			end
			BodyAssetMasks = T
		end
	end
	local v3, v4 = (function()
		-- upvalues: calculateValidBounds (upval), BodyAssetMasks (ref), p7 (copy), AssetCalculatorModule (upval), Part (copy), getBodyPartAssetEditableMeshes (upval), getHighestInflatingPointInEachAxis (upval), findMeshHandle (copy), tryReportInflationError (upval), AssetTypeEnum (copy), AnalyticsModule (upval)
		local ValidBounds, ValidBounds2 = calculateValidBounds(BodyAssetMasks, p7)
		
		if not ValidBounds then
			return false, ValidBounds2
		end
		local AssetMeshesValidationSpaceTransforms = AssetCalculatorModule.getAssetMeshesValidationSpaceTransforms(Part, p7)
		local BodyPartAssetEditableMeshes, BodyPartAssetEditableMeshes2 = getBodyPartAssetEditableMeshes(Part, p7)
		
		if not BodyPartAssetEditableMeshes then
			return false, BodyPartAssetEditableMeshes2
		end
		local HighestInflatingPointInEachAxis, HighestInflatingPointInEachAxis2 = getHighestInflatingPointInEachAxis(ValidBounds2, AssetMeshesValidationSpaceTransforms, BodyPartAssetEditableMeshes2, findMeshHandle, p7)
		
		if not HighestInflatingPointInEachAxis then
			return false, HighestInflatingPointInEachAxis2
		end
		local TryReportInflationErrorResult = tryReportInflationError(HighestInflatingPointInEachAxis2, AssetTypeEnum)
		
		if not TryReportInflationErrorResult:getFinalResults() then
			AnalyticsModule.reportFailure(AnalyticsModule.ErrorType.validateAccurateBoundingBox, nil, p7)
		end
		return TryReportInflationErrorResult:getFinalResults()
	end)()
	
	for _, Mask in Masks do
		Mask:Destroy()
	end
	return v3, v4
end

return Module