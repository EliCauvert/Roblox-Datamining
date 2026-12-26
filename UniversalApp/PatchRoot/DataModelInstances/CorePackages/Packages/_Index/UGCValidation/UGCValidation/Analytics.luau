-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.4ms ]]

local Parent = script.Parent
local _ = require(Parent.util.Types)
local RunService = game:GetService("RunService")
local UGCValidationService = game:GetService("UGCValidationService")
local StudioService = if RunService:IsStudio() then game:GetService("StudioService") else nil
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local GetEngineFeatureEngineUGCValidationReportScriptTimeModule = require(Parent.flags.getEngineFeatureEngineUGCValidationReportScriptTime)
local GetEngineFeatureEngineUGCValidationIECTelemetryModule = require(Parent.flags.getEngineFeatureEngineUGCValidationIECTelemetry)
local GetEngineFeatureEngineUGCValidateFACSJointTransformsWithinBoundsModule = require(Parent.flags.getEngineFeatureEngineUGCValidateFACSJointTransformsWithinBounds)
local GetEngineFeatureEngineUGCValidatePropertiesSensibleModule = require(Parent.flags.getEngineFeatureEngineUGCValidatePropertiesSensible)
local GetFFlagUGCValidationEyebrowEyelashSupportModule = require(Parent.flags.getFFlagUGCValidationEyebrowEyelashSupport)

local function joinTables(...)
	local T = {}
	
	for i = 1, select("#", ...) do
		for i1, Value in select(i, ...) do
			T[i1] = Value
		end
	end
	return T
end

local Config = {
	ErrorType = {
		resetPhysicsData_FailedToLoadMesh = "resetPhysicsData_FailedToLoadMesh",
		validateAccurateBoundingBox = "validateAccurateBoundingBox",
		validateScaleType_InvalidAvatarPartScaleType = "validateScaleType_InvalidAvatarPartScaleType",
		validateAssetCreator_DependencyNotOwnedByCreator = "validateAssetCreator_DependencyNotOwnedByCreator",
		validateAssetCreator_FailedToLoad = "validateAssetCreator_FailedToLoad",
		validateAssetCreator_TooManyDependencies = "validateAssetCreator_TooManyDependencies",
		validateAssetTransparency_AssetTransparencyThresholds = "validateAssetTransparency_AssetTransparencyThresholds",
		validateBodyPartCollisionFidelity = "validateBodyPartCollisionFidelity",
		validateCanLoad = "validateCanLoad",
		validateDependencies_IsNotApproved = "validateDependencies_IsNotApproved",
		validateDependencies_IsRestrictedUserId = "validateDependencies_IsRestrictedUserId",
		validateDependencies_IsReviewing = "validateDependencies_IsReviewing",
		validateDependencies_ParseFailure = "validateDependencies_ParseFailure",
		validateDescendantMeshMetrics_FailedToLoadMesh = "validateDescendantMeshMetrics_FailedToLoadMesh",
		validateDescendantMeshMetrics_HasSkinnedMeshMismatch = "validateDescendantMeshMetrics_HasSkinnedMeshMismatch",
		validateDescendantMeshMetrics_NoSkinningInfo = "validateDescendantMeshMetrics_NoSkinningInfo",
		validateDescendantMeshMetrics_TooFarFromOrigin = "validateDescendantMeshMetrics_TooFarFromOrigin",
		validateDynamicHeadMeshPartFormat_FailedToLoadMesh = "validateDynamicHeadMeshPartFormat_FailedToLoadMesh",
		validateDynamicHeadMeshPartFormat_ValidateDynamicHeadMesh = "validateDynamicHeadMeshPartFormat_ValidateDynamicHeadMesh",
		validateFullBody_IncorrectAssetTypeSet = "validateFullBody_IncorrectAssetTypeSet",
		validateFullBody_InstancesMissing = "validateFullBody_InstancesMissing",
		validateFullBody_MeshIdsMissing = "validateFullBody_MeshIdsMissing",
		validateHSR_NoWrapLayer = "validateHSR_NoWrapLayer",
		validateInstanceTree = "validateInstanceTree",
		validateInstanceTree_InvalidDescendants = "validateInstanceTree_InvalidDescendants",
		validateLayeredClothingAccessory_AssetTypeNotAllowedAsLayeredClothing = "validateLayeredClothingAccessory_AssetTypeNotAllowedAsLayeredClothing",
		validateLayeredClothingAccessory_FailedToLoadMesh = "validateLayeredClothingAccessory_FailedToLoadMesh",
		validateLayeredClothingAccessory_NoInnerCageId = "validateLayeredClothingAccessory_NoInnerCageId",
		validateLayeredClothingAccessory_NoMeshId = "validateLayeredClothingAccessory_NoMeshId",
		validateLayeredClothingAccessory_NoOuterCageId = "validateLayeredClothingAccessory_NoOuterCageId",
		validateLayeredClothingAccessory_NoWrapLayer = "validateLayeredClothingAccessory_NoWrapLayer",
		validateLayeredClothingAccessoryMeshPartAssetFormatMatch_MeshIdMismatch = "validateLayeredClothingAccessoryMeshPartAssetFormatMatch_MeshIdMismatch",
		validateLayeredClothingAccessoryMeshPartAssetFormatMatch_TextureIdMismatch = "validateLayeredClothingAccessoryMeshPartAssetFormatMatch_TextureIdMismatch",
		validateLegacyAccessory_AssetTypeNotAllowedAsRigidAccessory = "validateLegacyAccessory_AssetTypeNotAllowedAsRigidAccessory",
		validateLegacyAccessoryMeshPartAssetFormatMatch_MeshIdMismatch = "validateLegacyAccessoryMeshPartAssetFormatMatch_MeshIdMismatch",
		validateLegacyAccessoryMeshPartAssetFormatMatch_TextureIdMismatch = "validateLegacyAccessoryMeshPartAssetFormatMatch_TextureIdMismatch",
		validateLimbsAndTorso_FolderInfoMismatch = "validateLimbsAndTorso_FolderInfoMismatch",
		validateLimbsAndTorso_R6FolderHasChildren = "validateLimbsAndTorso_R6FolderHasChildren",
		validateLimbsAndTorso_TopLevelFolders = "validateLimbsAndTorso_TopLevelFolders",
		validateMeshPartAccessory_DoubleSided = "validateMeshPartAccessory_DoubleSided",
		validateMeshPartAccessory_FailedToLoadMesh = "validateMeshPartAccessory_FailedToLoadMesh",
		validateMeshPartAccessory_NoMeshId = "validateMeshPartAccessory_NoMeshId",
		validateMeshPartBodyPart_ValidateWithSchema = "validateMeshPartBodyPart_ValidateWithSchema",
		validatePackage_FailedToParse = "validatePackage_FailedToParse",
		validateSingleInstance_MultipleInstances = "validateSingleInstance_MultipleInstances",
		validateSingleInstance_ZeroInstances = "validateSingleInstance_ZeroInstances",
		validateSurfaceAppearances_InvalidAlphaMode = "validateSurfaceAppearances_InvalidAlphaMode",
		validateTags = "validateTags",
		validateThumbnailConfiguration_InvalidTarget = "validateThumbnailConfiguration_InvalidTarget",
		validateThumbnailConfiguration_OutsideView = "validateThumbnailConfiguration_OutsideView",
		validateDynamicHeadMeshPartFormat_ValidateDynamicHeadMeshControls = "validateDynamicHeadMeshPartFormat_ValidateDynamicHeadMeshControls",
		validateRenderMeshInsideOuterCageMesh_FailedToExecute = "validateRenderMeshInsideOuterCageMesh_FailedToExecute",
		validateRenderMeshInsideOuterCageMesh_MaxOutsideCageMeshExceeded = "validateRenderMeshInsideOuterCageMesh_MaxOutsideCageMeshExceeded",
		validateLayeredClothingAccessory_CageOriginOutOfBounds = "validateLayeredClothingAccessory_CageOriginOutOfBounds",
		validateBodyPart_CageOriginOutOfBounds = "validateBodyPart_CageOriginOutOfBounds",
		validateExcludedModifiedCageUVs_FailedToExecute = "validateExcludedModifiedCageUVs_FailedToExecute",
		validateExcludedModifiedCageUVs_UnexpectedUVValue = "validateExcludedModifiedCageUVs_UnexpectedUVValue",
		validateMainModifiedCageUVs_FailedToExecute = "validateMainModifiedCageUVs_FailedToExecute",
		validateMainModifiedCageUVs_TooFewModifiedUVsFound = "validateMainModifiedCageUVs_TooFewModifiedUVsFound",
		validateRenderMeshInsideModifiedOuterCageArea_FailedToExecute = "validateRenderMeshInsideModifiedOuterCageArea_FailedToExecute",
		validateRenderMeshInsideModifiedOuterCageArea_RenderMeshNotPositionedCorrectly = "validateRenderMeshInsideModifiedOuterCageArea_RenderMeshNotPositionedCorrectly",
		validateCagingRelevancy_FailedToExecute = "validateCagingRelevancy_FailedToExecute",
		validateCagingRelevancy_IrrelevantCaging = "validateCagingRelevancy_IrrelevantCaging",
		validateCageMeshDistance_FailedToExecute = "validateCageMeshDistance_FailedToExecute",
		validateCageMeshDistance_OuterCageToMeshDistance = "validateCageMeshDistance_OuterCageToMeshDistance",
		validatePartSizeWithinRenderSizeLimits_SizeExceeded = "validatePartSizeWithinRenderSizeLimits_SizeExceeded",
		validateLayeredClothingAccessory_HandleIsScaled = "validateLayeredClothingAccessory_HandleIsScaled",
		resetPhysicsData_LargeMass = "resetPhysicsData_LargeMass",
		validateBodyAttPosRelativeToParent_PartAboveParent = "validateBodyAttPosRelativeToParent_PartAboveParent",
		validateBodyAttPosRelativeToParent_ParentBelowPart = "validateBodyAttPosRelativeToParent_ParentBelowPart",
		validateBodyBlockingTests_ZeroMeshSize = "validateBodyBlockingTests_ZeroMeshSize",
		validateFullBody_ZeroMeshSize = "validateFullBody_ZeroMeshSize",
		validateDeformedLayeredClothingInRenderBounds_FailedToExecute = "validateDeformedLayeredClothingInRenderBounds_FailedToExecute",
		validateDeformedLayeredClothingInRenderBounds_ClothingOutOfBounds = "validateDeformedLayeredClothingInRenderBounds_ClothingOutOfBounds"
	}
}
Config.ErrorType.validateMeshSizeProperty_FailedToLoadMesh = "validateMeshSizeProperty_FailedToLoadMesh"
Config.ErrorType.validateMeshSizeProperty_Mismatch = "validateMeshSizeProperty_Mismatch"
Config.ErrorType.validateBodyPartVertsSkinnedToR15_FailedToFetchSkinning = "validateBodyPartVertsSkinnedToR15_FailedToFetchSkinning"
Config.ErrorType.validateBodyPartVertsSkinnedToR15_BodyIsSkinnedToFakeJoints = "validateBodyPartVertsSkinnedToR15_BodyIsSkinnedToFakeJoints"
Config.ErrorType.validateSkinningTransfer_FailedToExecute = "validateSkinningTransfer_FailedToExecute"
Config.ErrorType.validateSkinningTransfer_BodyPartsWithSpecialJoints = "validateSkinningTransfer_BodyPartsWithSpecialJoints"
Config.ErrorType.validateSkinningTransfer_SkinningTransferOverride = "validateSkinningTransfer_SkinningTransferOverride"
Config.ErrorType.validateSkinningTransfer_Weights = "validateSkinningTransfer_Weights"

if GetFFlagUGCValidationEyebrowEyelashSupportModule() then
	Config.ErrorType.validateSkinningTransfer_RequiredAssetTypes = "validateSkinningTransfer_RequiredAssetTypes"
end
if GetEngineFeatureEngineUGCValidatePropertiesSensibleModule() then
	Config.ErrorType.validatePropertiesSensible_IncorrectPropertiesFound = "validatePropertiesSensible_IncorrectPropertiesFound"
end
Config.ErrorType.validateHSR_FileDataInvalid = "validateHSR_FileDataInvalid"
Config.ErrorType.validataHSR_HSRMeshIdsMismatch = "validataHSR_HSRMeshIdsMismatch"

if GetEngineFeatureEngineUGCValidateFACSJointTransformsWithinBoundsModule() then
	Config.ErrorType.validateFACSJointTransformsWithinBounds_Error = "validateFACSJointTransformsWithinBounds_Error"
	Config.ErrorType.validateFACSJointTransformsWithinBounds_OOB = "validateFACSJointTransformsWithinBounds_OOB"
end
setmetatable(Config.ErrorType, {
	__index = function(_, p1): string
		return `UNREGISTERED_{p1}`
	end
})
Config.metadata = {}

function Config.setMetadata(List)
	-- upvalues: Config (copy)
	local Metadata = {}
	
	for i, Value in List do
		Metadata[i] = tostring(Value)
	end
	Config.metadata = Metadata
end

function Config.shouldReportIECTelemetry(p1)
	-- upvalues: GetEngineFeatureEngineUGCValidationIECTelemetryModule (copy), RunService (copy)
	return if GetEngineFeatureEngineUGCValidationIECTelemetryModule() and p1 then not RunService:IsStudio() and p1.allowEditableInstances and p1.isServer else false
end

function Config.reportCounter(Success, ValidationType, p1)
	-- upvalues: Config (copy), UGCValidationService (copy)
	if Config.shouldReportIECTelemetry(p1) then
		UGCValidationService:ReportUGCValidationCounter(Success, ValidationType)
	end
end

function Config.reportFailure(ErrorType, p1, p2)
	-- upvalues: RunService (copy), joinTables (copy), Config (copy), RbxAnalyticsService (copy), StudioService (copy), UGCValidationService (copy)
	RbxAnalyticsService:SendEventDeferred(if RunService:IsStudio() then "studio" else "rcc", "ugcValidation", "failure", (joinTables(Config.metadata, p1 or {}, {
		errorType = ErrorType,
		studioSid = RbxAnalyticsService:GetSessionId(),
		clientId = RbxAnalyticsService:GetClientId(),
		placeId = game.PlaceId,
		userId = if StudioService then StudioService:GetUserId() else 0
	})))
	
	if Config.shouldReportIECTelemetry(p2) then
		UGCValidationService:ReportUGCValidationFailureTelemetry(ErrorType)
	end
end

function Config.reportThumbnailing(Time, p1)
	-- upvalues: RunService (copy), joinTables (copy), Config (copy), RbxAnalyticsService (copy), StudioService (copy)
	RbxAnalyticsService:SendEventDeferred(if RunService:IsStudio() then "studio" else "rcc", "ugcValidation", "thumbnailing", (joinTables(Config.metadata, p1 or {}, {
		time = Time,
		studioSid = RbxAnalyticsService:GetSessionId(),
		clientId = RbxAnalyticsService:GetClientId(),
		placeId = game.PlaceId,
		userId = if StudioService then StudioService:GetUserId() else 0
	})))
end

function Config.recordScriptTime(Key, p1, p2)
	-- upvalues: GetEngineFeatureEngineUGCValidationReportScriptTimeModule (copy)
	if not GetEngineFeatureEngineUGCValidationReportScriptTimeModule() then return end
	if not p2.scriptTimes then
		p2.scriptTimes = {}
	end
	local ScriptTimes = p2.scriptTimes
	
	if not ScriptTimes[Key] then
		ScriptTimes[Key] = 0
	end
	ScriptTimes[Key] += tick() - p1
end

function Config.reportScriptTimes(p1)
	-- upvalues: GetEngineFeatureEngineUGCValidationReportScriptTimeModule (copy), RunService (copy), Config (copy), UGCValidationService (copy)
	if not GetEngineFeatureEngineUGCValidationReportScriptTimeModule() then return end
	if p1.isServer and not RunService:IsStudio() and p1.scriptTimes then
		assert(Config.metadata, "Metadata is never nil")
		local Entrypoint = Config.metadata.entrypoint
		UGCValidationService:ReportUGCValidationTelemetry(if p1.assetTypeEnum then p1.assetTypeEnum.Name elseif Entrypoint and type(Entrypoint) == "string" and #Entrypoint > 0 then Entrypoint else "FullBody", p1.scriptTimes)
	end
end

return Config