-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local UGCValidationService = game:GetService("UGCValidationService")
local UGCValidationModule = require(game:GetService("CorePackages").Packages.UGCValidation)
local UGCValidationWithContextEntrypointFeatureEngineFeature = game:GetEngineFeature("UGCValidationWithContextEntrypointFeature")
local UGCValidateMigrateSchemaProperties2 = game:DefineFastFlag("UGCValidateMigrateSchemaProperties2", false)
local UGCValidateForwardIECRestrictedUserIds = game:DefineFastFlag("UGCValidateForwardIECRestrictedUserIds", false)

local function UGCValidationFunction(p1)
	-- upvalues: UGCValidationWithContextEntrypointFeatureEngineFeature (copy), UGCValidationModule (copy), UGCValidateMigrateSchemaProperties2 (copy), UGCValidateForwardIECRestrictedUserIds (copy)
	local Instances = p1.instances
	local AssetType = p1.assetType
	local IsServer = p1.isServer
	local FullBodyData = p1.fullBodyData
	local AllowUnreviewedAssets = p1.allowUnreviewedAssets
	local RestrictedUserIds = p1.restrictedUserIds
	local Token = p1.token
	local UniverseId = p1.universeId
	local RequireAllFolders = p1.requireAllFolders
	local Set = {
		skipSnapshot = true,
		skipPhysicsDataReset = true,
		skipValidateHSR = true
	}
	local ValidateFullBodyWithContextResult = nil
	local ValidateFullBodyWithContextResult2 = nil
	
	if UGCValidationWithContextEntrypointFeatureEngineFeature then
		local Data = {
			allowEditableInstances = true,
			shouldYield = true,
			validateMeshPartAccessories = true,
			instances = Instances,
			assetTypeEnum = AssetType,
			isServer = IsServer,
			allowUnreviewedAssets = AllowUnreviewedAssets,
			restrictedUserIds = RestrictedUserIds,
			token = Token,
			universeId = UniverseId,
			requireAllFolders = RequireAllFolders,
			bypassFlags = Set
		}
		local Data1 = {
			allowEditableInstances = true,
			shouldYield = true,
			validateMeshPartAccessories = false,
			fullBodyData = FullBodyData,
			isServer = IsServer,
			bypassFlags = Set,
			requireAllFolders = RequireAllFolders
		}
		
		if FullBodyData then
			ValidateFullBodyWithContextResult, ValidateFullBodyWithContextResult2 = UGCValidationModule.validateFullBodyWithContext(Data1)
		else
			ValidateFullBodyWithContextResult, ValidateFullBodyWithContextResult2 = UGCValidationModule.validateWithContext(Data)
		end
	elseif FullBodyData then
		ValidateFullBodyWithContextResult, ValidateFullBodyWithContextResult2 = UGCValidationModule.validateFullBody(FullBodyData, IsServer, true, Set, true, RequireAllFolders)
	else
		ValidateFullBodyWithContextResult, ValidateFullBodyWithContextResult2 = UGCValidationModule.validate(Instances, AssetType, IsServer, AllowUnreviewedAssets, RestrictedUserIds, Token, UniverseId, true, Set, true, true, RequireAllFolders)
	end
	local Data = {
		source = if IsServer then "InExpServer" else "InExpClient",
		enforceR15FolderStructure = RequireAllFolders or false,
		skipAssetQualityChecks = UGCValidationModule.shouldSkipAssetQualityChecks and UGCValidationModule.shouldSkipAssetQualityChecks() or nil,
		iecConfigs = if UGCValidateMigrateSchemaProperties2 then {
			token = Token,
			universeId = UniverseId,
			restrictedUserIds = if UGCValidateForwardIECRestrictedUserIds then RestrictedUserIds else nil
		} else nil
	}
	local ValidateFinalizedBundleResult = if FullBodyData then UGCValidationModule.ValidateFinalizedBundle(FullBodyData, Enum.BundleType.BodyParts, Data) else UGCValidationModule.ValidateAsset(Instances, AssetType, Data)
	local CombineResultsIntoLegacyResult, CombineResultsIntoLegacyResult2 = UGCValidationModule.combineResultsIntoLegacy(ValidateFullBodyWithContextResult, ValidateFullBodyWithContextResult2, ValidateFinalizedBundleResult)
	
	if CombineResultsIntoLegacyResult then
		return true, { "Success" }
	else
		return false, CombineResultsIntoLegacyResult2
	end
end

return function()
	-- upvalues: UGCValidationService (copy), UGCValidationFunction (copy)
	UGCValidationService:RegisterUGCValidationFunction(UGCValidationFunction)
end