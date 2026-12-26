-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local Parent = script.Parent.Parent.Parent
local ConstantsModule = require(Parent.Constants)
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local BoundsDataUtilsModule = require(Parent.util.BoundsDataUtils)
local BoundsCalculatorModule = require(Parent.util.BoundsCalculator)
local GetFFlagUGCValidateHeadAboveTorsoModule = require(Parent.flags.getFFlagUGCValidateHeadAboveTorso)
local GetFStringUGCValidateLegHipAttachmentRangeModule = require(Parent.flags.GetFStringUGCValidateLegHipAttachmentRange)
local GetFStringUGCValidateAllowedLegOverlapMultiplierModule = require(Parent.flags.GetFStringUGCValidateAllowedLegOverlapMultiplier)
local Module = {
	categories = {
		ValidationEnumsModule.UploadCategory.TORSO_AND_LIMBS,
		ValidationEnumsModule.UploadCategory.FULL_BODY
	},
	requiredData = {
		ValidationEnumsModule.SharedDataMember.rootInstance,
		ValidationEnumsModule.SharedDataMember.renderMeshesData
	}
}

if GetFFlagUGCValidateHeadAboveTorsoModule() then
	Module.conditionalData = {
		ValidationEnumsModule.SharedDataMember.fullBodyPartsMetrics
	}
end
Module.expectedFailures = {}

local function validateAttachmentPosition(p1, RootInstance, AssetType)
	-- upvalues: GetFStringUGCValidateLegHipAttachmentRangeModule (copy), ErrorSourceStringsModule (copy)
	if AssetType == Enum.AssetType.RightLeg then
		local ScaledX = RootInstance.RightUpperLeg.Size.X * GetFStringUGCValidateLegHipAttachmentRangeModule.asNumber()
		
		if ScaledX < RootInstance.RightUpperLeg.RightHipRigAttachment.CFrame.Position.X then
			p1:fail(ErrorSourceStringsModule.Keys.LegsSeparated_HipAttachmentOutOfRange, {
				attachmentPath = "RightUpperLeg.RightHipRigAttachment.CFrame.Position.X",
				comparison = "greater than",
				currentValue = string.format("%.2f", RootInstance.RightUpperLeg.RightHipRigAttachment.CFrame.Position.X),
				cutoff = string.format("%.2f", ScaledX)
			})
		end
	elseif AssetType == Enum.AssetType.LeftLeg then
		local ScaledAsNumberResult = -RootInstance.LeftUpperLeg.Size.X * GetFStringUGCValidateLegHipAttachmentRangeModule.asNumber()
		
		if RootInstance.LeftUpperLeg.LeftHipRigAttachment.CFrame.Position.X < ScaledAsNumberResult then
			p1:fail(ErrorSourceStringsModule.Keys.LegsSeparated_HipAttachmentOutOfRange, {
				attachmentPath = "LeftUpperLeg.LeftHipRigAttachment.CFrame.Position.X",
				comparison = "less than",
				currentValue = string.format("%.2f", RootInstance.LeftUpperLeg.LeftHipRigAttachment.CFrame.Position.X),
				cutoff = string.format("%.2f", ScaledAsNumberResult)
			})
		end
	end
end

local function calculateBounds(p1, List)
	-- upvalues: BoundsDataUtilsModule (copy)
	local CombineBoundsResult = {}
	
	for _, Value in List do
		CombineBoundsResult = BoundsDataUtilsModule.combineBounds(CombineBoundsResult, p1[Value].boundsData)
	end
	return CombineBoundsResult
end

local function buildEditableMeshesFromSharedData(p2)
	local T = {}
	
	for ChildName, Value in p2.renderMeshesData do
		local Child = p2.rootInstance:FindFirstChild(ChildName, true)
		
		if Child and Value.editable then
			T[Child] = { MeshId = { created = false, instance = Value.editable } }
		end
	end
	return T
end

local function createAllBodyPartsFromRootInstance(RootInstance)
	local Parts = {}
	
	for _, Part in RootInstance:GetChildren() do
		if Part:IsA("MeshPart") then
			Parts[Part.Name] = Part
		end
	end
	return Parts
end

local function checkLegOverlap(p3, FullBodyPartsMetrics)
	-- upvalues: calculateBounds (copy), ConstantsModule (copy), BoundsDataUtilsModule (copy), GetFStringUGCValidateAllowedLegOverlapMultiplierModule (copy), ErrorSourceStringsModule (copy)
	local Bounds = calculateBounds(FullBodyPartsMetrics, {
		ConstantsModule.NAMED_R15_BODY_PARTS.LeftUpperLeg,
		ConstantsModule.NAMED_R15_BODY_PARTS.LeftLowerLeg,
		ConstantsModule.NAMED_R15_BODY_PARTS.LeftFoot
	})
	local BoundsCenters = BoundsDataUtilsModule.calculateBoundsCenters(Bounds)
	local BoundsDimensions = BoundsDataUtilsModule.calculateBoundsDimensions(Bounds)
	local Bounds1 = calculateBounds(FullBodyPartsMetrics, {
		ConstantsModule.NAMED_R15_BODY_PARTS.RightUpperLeg,
		ConstantsModule.NAMED_R15_BODY_PARTS.RightLowerLeg,
		ConstantsModule.NAMED_R15_BODY_PARTS.RightFoot
	})
	local BoundsCenters1 = BoundsDataUtilsModule.calculateBoundsCenters(Bounds1)
	local BoundsDimensions1 = BoundsDataUtilsModule.calculateBoundsDimensions(Bounds1)
	
	if not BoundsCenters or not BoundsDimensions or not BoundsCenters1 or not BoundsDimensions1 then return end
	local XDelta = (BoundsDimensions.X + BoundsDimensions1.X) * 0.5 - (BoundsCenters1.X - BoundsCenters.X)
	
	if XDelta <= 0 then return end
	local ScaledX = BoundsDimensions.X * GetFStringUGCValidateAllowedLegOverlapMultiplierModule.asNumber()
	local ScaledX1 = BoundsDimensions1.X * GetFStringUGCValidateAllowedLegOverlapMultiplierModule.asNumber()
	
	if ScaledX < XDelta or ScaledX1 < XDelta then
		p3:fail(ErrorSourceStringsModule.Keys.LegsSeparated_LegsOverlap, {
			overlap = string.format("%.2f", XDelta),
			leftMax = string.format("%.2f", ScaledX),
			rightMax = string.format("%.2f", ScaledX1)
		})
	end
end

local function validateFullBodySeparation(p3, p4)
	-- upvalues: GetFFlagUGCValidateHeadAboveTorsoModule (copy), checkLegOverlap (copy), createAllBodyPartsFromRootInstance (copy), buildEditableMeshesFromSharedData (copy), ValidationEnumsModule (copy), BoundsCalculatorModule (copy), ErrorSourceStringsModule (copy)
	if GetFFlagUGCValidateHeadAboveTorsoModule() then
		local FullBodyPartsMetrics = p4.fullBodyPartsMetrics
		
		if FullBodyPartsMetrics and next(FullBodyPartsMetrics) then
			checkLegOverlap(p3, FullBodyPartsMetrics)
			
			return
		end
	else
		local AllBodyPartsFromRootInstance = createAllBodyPartsFromRootInstance(p4.rootInstance)
		local IndividualFullBodyPartsData, IndividualFullBodyPartsData2, IndividualFullBodyPartsData3 = BoundsCalculatorModule.calculateIndividualFullBodyPartsData(AllBodyPartsFromRootInstance, {
			isServer = p4.consumerConfig.consumerEnv == ValidationEnumsModule.ConsumerEnv.Backend,
			editableMeshes = buildEditableMeshesFromSharedData(p4)
		}, nil, false)
		
		if IndividualFullBodyPartsData then
			checkLegOverlap(p3, IndividualFullBodyPartsData3)
		else
			p3:fail(ErrorSourceStringsModule.Keys.LegsSeparated_BoundsCalculationFailed, {
				details = if IndividualFullBodyPartsData2 then table.concat(IndividualFullBodyPartsData2, "; ") else "Unknown error"
			})
		end
	end
end

local function getAssetTypeFromUploadEnum(p3) --[[ Line: 167 | Recovered 1 call inlined by the compiler ]]
	return if p3.uploadEnum and p3.uploadEnum.assetType then p3.uploadEnum.assetType else nil
end

function Module.run(p3, p4)
	-- upvalues: ValidationEnumsModule (copy), validateFullBodySeparation (copy), validateAttachmentPosition (copy), getAssetTypeFromUploadEnum (copy)
	if p4.uploadCategory == ValidationEnumsModule.UploadCategory.FULL_BODY then
		validateFullBodySeparation(p3, p4)
		
		return
	end
	local AssetTypeFromUploadEnum = getAssetTypeFromUploadEnum(p4)
	
	if not AssetTypeFromUploadEnum then return end
	if AssetTypeFromUploadEnum == Enum.AssetType.RightLeg or AssetTypeFromUploadEnum == Enum.AssetType.LeftLeg then
		validateAttachmentPosition(p3, p4.rootInstance, AssetTypeFromUploadEnum)
	end
end

return Module