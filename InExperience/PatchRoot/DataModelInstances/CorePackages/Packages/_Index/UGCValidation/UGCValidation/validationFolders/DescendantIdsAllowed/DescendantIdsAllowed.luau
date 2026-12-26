-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.3ms ]]

local Parent = script.Parent.Parent.Parent
local ConstantsModule = require(Parent.Constants)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)
local _ = require(Parent.util.Types)
local ValidationEnumsModule = require(Parent.validationSystem.ValidationEnums)
local RunService = game:GetService("RunService")
local CanPublishAssetsModule = require(Parent.util.canPublishAssets)
local GetAssetCreationDetailsModule = require(Parent.util.getAssetCreationDetails)
local GetAssetCreationDetailsRCCModule = require(Parent.util.getAssetCreationDetailsRCC)
local GetFFlagUGCValidateForwardIECRestrictedUserIdsModule = require(Parent.flags.getFFlagUGCValidateForwardIECRestrictedUserIds)
local GetFFlagUGCValidateBackendInExperienceViaCanPublishModule = require(Parent.flags.getFFlagUGCValidateBackendInExperienceViaCanPublish)
local GetFFlagUGCValidateMakeupCategoryParityModule = require(Parent.flags.getFFlagUGCValidateMakeupCategoryParity)
local GetFFlagUGCValidateRejectUnsupportedCreatorTypesModule = require(Parent.flags.getFFlagUGCValidateRejectUnsupportedCreatorTypes)
local Set = { MODERATION_STATE_REVIEWING = true, Reviewing = true }
local Set1 = { MODERATION_STATE_APPROVED = true, Approved = true }

local function validateConfiguredCreators(p1, RestrictedUserIds): boolean
	-- upvalues: ErrorSourceStringsModule (copy)
	for _, RestrictedUserId in RestrictedUserIds do
		if RestrictedUserId.creatorType == "Experience" then
			p1:fail(ErrorSourceStringsModule.Keys.ExperienceCreatorNotSupported, {
				CreatorType = RestrictedUserId.creatorType,
				CreatorId = RestrictedUserId.id
			})
			
			return false
		elseif RestrictedUserId.creatorType ~= "User" and RestrictedUserId.creatorType ~= "Group" then
			p1:fail(ErrorSourceStringsModule.Keys.UnsupportedCreatorType, {
				CreatorType = RestrictedUserId.creatorType,
				CreatorId = RestrictedUserId.id
			})
			
			return false
		end
	end
	return true
end

local function collectContentIdsArray(List)
	local List1 = {}
	
	for i, _ in List do
		table.insert(List1, i)
	end
	return List1
end

local function runStudio(p2, RootInstance, ContentIds)
	-- upvalues: GetAssetCreationDetailsModule (copy), ErrorSourceStringsModule (copy), ConstantsModule (copy)
	local List = {}
	
	for i, _ in ContentIds do
		table.insert(List, i)
	end
	if #List == 0 then return end
	local AssetCreationDetailsModule, AssetCreationDetailsModule2 = GetAssetCreationDetailsModule(List)
	
	if not AssetCreationDetailsModule or #AssetCreationDetailsModule2 ~= #List then
		p2:fail(ErrorSourceStringsModule.Keys.DescendantIdFetchFailed, { InstanceFullName = RootInstance:GetFullName() })
		
		return
	end
	for _, Value in AssetCreationDetailsModule2 do
		if Value.status == ConstantsModule.ASSET_STATUS.UNKNOWN or (Value.status == ConstantsModule.ASSET_STATUS.REVIEW_PENDING or Value.status == ConstantsModule.ASSET_STATUS.MODERATED) then
			local Text = tostring(Value.assetId)
			local ContentId = ContentIds[Text]
			local Formatted: string = if ContentId then string.format("%s.%s ( %s )", ContentId[1].instance:GetFullName(), ContentId[1].fieldName, Text) else Text
			p2:fail(ErrorSourceStringsModule.Keys.DescendantIdNotApproved, { ModerationMessages = Formatted })
		end
	end
end

local function buildOwnerLookup(List)
	local T = {}
	
	for _, Value in List do
		T[tonumber(Value.id)] = true
	end
	return T
end

local function buildTypedCreatorLookup(RestrictedUserIds)
	local Config = { User = {}, Group = {} }
	
	for _, RestrictedUserId in RestrictedUserIds do
		Config[RestrictedUserId.creatorType][tonumber(RestrictedUserId.id)] = true
	end
	return Config
end

local function runBackend(p3, ContentIds, BackendConfigs)
	-- upvalues: GetFFlagUGCValidateRejectUnsupportedCreatorTypesModule (copy), validateConfiguredCreators (copy), buildTypedCreatorLookup (copy), GetAssetCreationDetailsRCCModule (copy), ErrorSourceStringsModule (copy), Set (copy), Set1 (copy)
	local RestrictedUserIds = BackendConfigs.restrictedUserIds
	
	if not RestrictedUserIds or #RestrictedUserIds == 0 then return end
	local FFlagUGCValidateRejectUnsupportedCreatorTypesModule = GetFFlagUGCValidateRejectUnsupportedCreatorTypesModule()
	local T = {}
	
	if FFlagUGCValidateRejectUnsupportedCreatorTypesModule then
		if not validateConfiguredCreators(p3, RestrictedUserIds) then return end
		T = buildTypedCreatorLookup(RestrictedUserIds)
	end
	local T1 = {}
	
	for AssetId, RestrictedUserId in RestrictedUserIds do
		T1[tonumber(RestrictedUserId.id)] = true
	end
	for AssetId, ContentId in ContentIds do
		local v1 = ContentId[1]
		local AssetCreationDetailsRCCModule, AssetCreationDetailsRCCModule2 = GetAssetCreationDetailsRCCModule(AssetId)
		
		if not AssetCreationDetailsRCCModule then
			p3:forceError("Failed to load asset")
		end
		local Creator = AssetCreationDetailsRCCModule2.creationContext.creator
		local NoFFlagUGCValidateRejectUnsupportedCreatorTypesModule: boolean = not FFlagUGCValidateRejectUnsupportedCreatorTypesModule or (if Creator.userId == nil then Creator.groupId ~= nil and T.Group[tonumber(Creator.groupId)] == true else T.User[tonumber(Creator.userId)] == true)
		
		if not T1[tonumber(if Creator.userId then Creator.userId else Creator.groupId)] or not NoFFlagUGCValidateRejectUnsupportedCreatorTypesModule then
			p3:fail(ErrorSourceStringsModule.Keys.DescendantIdNotOwned, {
				AssetId = AssetId,
				InstanceFullName = v1.instance:GetFullName(),
				FieldName = v1.fieldName
			})
		end
		local ModerationState = AssetCreationDetailsRCCModule2.moderationResult.moderationState
		
		if Set[ModerationState] then
			p3:forceError("Failed to load asset " .. v1.instance:GetFullName() .. "." .. v1.fieldName .. " ( " .. AssetId .. " ) that is still going through the review process. Please, wait for a notification of completion from the review process and try again.")
		end
		if not Set1[ModerationState] then
			p3:fail(ErrorSourceStringsModule.Keys.DescendantIdNotApproved, {
				ModerationMessages = string.format("%s.%s ( %s )", v1.instance:GetFullName(), v1.fieldName, AssetId)
			})
		end
	end
end

local function runCanPublishOwnershipCheck(p4, RootInstance, ContentIds, IecConfigs)
	-- upvalues: GetFFlagUGCValidateRejectUnsupportedCreatorTypesModule (copy), validateConfiguredCreators (copy), GetFFlagUGCValidateBackendInExperienceViaCanPublishModule (copy), GetFFlagUGCValidateForwardIECRestrictedUserIdsModule (copy), RunService (copy), CanPublishAssetsModule (copy), ErrorSourceStringsModule (copy)
	if GetFFlagUGCValidateRejectUnsupportedCreatorTypesModule() and not validateConfiguredCreators(p4, IecConfigs.restrictedUserIds or {}) then return end
	local HasUniverseId: boolean = GetFFlagUGCValidateBackendInExperienceViaCanPublishModule() and (IecConfigs.token == nil and IecConfigs.universeId ~= nil)
	
	if not IecConfigs.token and not HasUniverseId or GetFFlagUGCValidateForwardIECRestrictedUserIdsModule() and RunService:IsStudio() then return end
	local CanPublishAssetsModule1 = CanPublishAssetsModule(ContentIds, if GetFFlagUGCValidateForwardIECRestrictedUserIdsModule() or HasUniverseId then IecConfigs.restrictedUserIds or {} else {}, IecConfigs.token, IecConfigs.universeId, true)
	
	if CanPublishAssetsModule1.status == "tooManyAssets" then
		p4:fail(ErrorSourceStringsModule.Keys.DescendantIdsTooMany, { InstanceFullName = RootInstance:GetFullName() })
		
		return
	end
	if CanPublishAssetsModule1.status == "loadFailed" then
		p4:fail(ErrorSourceStringsModule.Keys.DescendantIdFetchFailed, { InstanceFullName = RootInstance:GetFullName() })
		
		return
	end
	local Verdicts = CanPublishAssetsModule1.verdicts
	
	if not Verdicts then return end
	for _, Verdict in Verdicts do
		if not Verdict.allowed then
			p4:fail(ErrorSourceStringsModule.Keys.DescendantIdNotOwned, {
				AssetId = Verdict.assetId,
				InstanceFullName = Verdict.entry.instance:GetFullName(),
				FieldName = Verdict.entry.fieldName
			})
		end
	end
end

return {
	categories = if GetFFlagUGCValidateMakeupCategoryParityModule() then ConstantsModule.AllAssetUploadCategories else ConstantsModule.AllAssetUploadCategoriesIncludingMakeup,
	requiredData = {
		ValidationEnumsModule.SharedDataMember.rootInstance,
		ValidationEnumsModule.SharedDataMember.consumerConfig,
		ValidationEnumsModule.SharedDataMember.contentIds
	},
	expectedFailures = {},
	run = function(p5, p6)
		-- upvalues: ValidationEnumsModule (copy), runStudio (copy), GetFFlagUGCValidateBackendInExperienceViaCanPublishModule (copy), runCanPublishOwnershipCheck (copy), runBackend (copy)
		local ConsumerConfig = p6.consumerConfig
		
		if ConsumerConfig.source == "AutoSetup" then return end
		local RootInstance = p6.rootInstance
		local ContentIds = p6.contentIds
		local ValidationEnv = ConsumerConfig.validationEnv
		
		if ValidationEnv == ValidationEnumsModule.ValidationEnv.Studio then
			runStudio(p5, RootInstance, ContentIds)
			
			return
		end
		if ValidationEnv == ValidationEnumsModule.ValidationEnv.Backend then
			local BackendConfigs = ConsumerConfig.backendConfigs
			
			if GetFFlagUGCValidateBackendInExperienceViaCanPublishModule() and BackendConfigs.universeId then
				runCanPublishOwnershipCheck(p5, RootInstance, ContentIds, {
					universeId = BackendConfigs.universeId,
					restrictedUserIds = BackendConfigs.restrictedUserIds
				})
			else
				runBackend(p5, ContentIds, BackendConfigs)
			end
		elseif ValidationEnv == ValidationEnumsModule.ValidationEnv.IEC then
			runCanPublishOwnershipCheck(p5, RootInstance, ContentIds, ConsumerConfig.iecConfigs)
		end
	end
}