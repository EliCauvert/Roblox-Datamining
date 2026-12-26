-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.5ms ]]

local Parent = script.Parent.Parent
local PromiseModule = require(Parent.Parent.Promise)
game:DefineFastInt("UGCValidationCanPublishRequestPageSize", 50)
game:DefineFastInt("UGCValidationMaxAssetSizeAllowed", 500)
local AnalyticsModule = require(Parent.Analytics)
local APIUtilModule = require(Parent.util.APIUtil)
local _ = require(Parent.util.Types)
local HttpService = game:GetService("HttpService")
local Formatted = string.format("https://apis.%s", (APIUtilModule.getBaseDomain()))
local UGCValidationCanPublishRequestPageSizeFastInt = game:GetFastInt("UGCValidationCanPublishRequestPageSize")
local UGCValidationMaxAssetSizeAllowedFastInt = game:GetFastInt("UGCValidationMaxAssetSizeAllowed")
local ConstantsModule = require(Parent.Constants)
local FailureReasonsAccumulatorModule = require(Parent.util.FailureReasonsAccumulator)
local GetFStringUGCValidationReferenceMeshIdWhitelistForIECModule = require(Parent.flags.getFStringUGCValidationReferenceMeshIdWhitelistForIEC)
local GetFFlagUGCValidateRejectUnsupportedCreatorTypesModule = require(Parent.flags.getFFlagUGCValidateRejectUnsupportedCreatorTypes)

local function getWhitelistIds()
	-- upvalues: GetFStringUGCValidationReferenceMeshIdWhitelistForIECModule (copy)
	local T = {}
	local FStringUGCValidationReferenceMeshIdWhitelistForIECModule: string = GetFStringUGCValidationReferenceMeshIdWhitelistForIECModule()
	
	if #FStringUGCValidationReferenceMeshIdWhitelistForIECModule == 0 then
		return T
	end
	for i in string.gmatch(FStringUGCValidationReferenceMeshIdWhitelistForIECModule, "([^,%s]+)") do
		T[i] = true
	end
	return T
end

local function createCanPublishPromise(Url, AssetIds, RestrictedEntities, p1, UniverseId)
	-- upvalues: PromiseModule (copy), HttpService (copy), ConstantsModule (copy)
	if #AssetIds == 0 then
		return PromiseModule.resolve()
	else
		return PromiseModule.new(function(Callback1, Callback)
			-- upvalues: HttpService (upval), AssetIds (copy), RestrictedEntities (copy), UniverseId (copy), Url (copy), ConstantsModule (upval), p1 (copy)
			HttpService:RequestInternal({
				Method = "POST",
				Url = Url,
				Body = HttpService:JSONEncode({
					assetIds = AssetIds,
					restrictedEntities = RestrictedEntities,
					universeId = UniverseId
				}),
				Headers = {
					[ConstantsModule.ExperienceAuthHeaderKey] = p1,
					[ConstantsModule.ContentType] = ConstantsModule.ApplicationJson
				}
			}):Start(function(p2, p3)
				-- upvalues: HttpService (upval), Callback1 (copy), Callback (copy)
				if p2 and p3.StatusCode == 200 then
					Callback1((HttpService:JSONDecode(p3.Body)))
				else
					Callback()
				end
			end)
		end)
	end
end

return function(List, p1)
	-- upvalues: GetFFlagUGCValidateRejectUnsupportedCreatorTypesModule (copy), Formatted (copy), FailureReasonsAccumulatorModule (copy), UGCValidationMaxAssetSizeAllowedFastInt (copy), AnalyticsModule (copy), UGCValidationCanPublishRequestPageSizeFastInt (copy), PromiseModule (copy), HttpService (copy), ConstantsModule (copy), GetFStringUGCValidationReferenceMeshIdWhitelistForIECModule (copy), getWhitelistIds (copy)
	local IsServer = p1.isServer
	local RestrictedUserIds = if p1.restrictedUserIds then p1.restrictedUserIds else {}
	local Token = p1.token
	local UniverseId = p1.universeId
	
	if GetFFlagUGCValidateRejectUnsupportedCreatorTypesModule() then
		for _, RestrictedUserId in RestrictedUserIds do
			if RestrictedUserId.creatorType == "Experience" then
				return false, {
					`Experience creators are not supported. CreatorType: Experience, CreatorId: {tostring(RestrictedUserId.id)}.`
				}
			elseif RestrictedUserId.creatorType ~= "User" and RestrictedUserId.creatorType ~= "Group" then
				return false, {
					`Unsupported creator type. CreatorType: {tostring(RestrictedUserId.creatorType)}, CreatorId: {tostring(RestrictedUserId.id)}.`
				}
			end
		end
	else
		local Config = { User = {}, Group = {} }
		
		for _, RestrictedUserId in ipairs(RestrictedUserIds) do
			Config[RestrictedUserId.creatorType][tonumber(RestrictedUserId.id)] = true
		end
	end
	local Text = Formatted .. (if IsServer then "packages-api/v1/rcc/canPublish" else "packages-api/v1/canPublish")
	local NewFailureReasonsAccumulator = FailureReasonsAccumulatorModule.new()
	local T = {}
	local ResolveResults = {}
	local Count = 0
	
	for i, _ in List do
		if not T[i] then
			Count += 1
			T[i] = true
		end
	end
	if UGCValidationMaxAssetSizeAllowedFastInt < Count then
		AnalyticsModule.reportFailure(AnalyticsModule.ErrorType.validateAssetCreator_TooManyDependencies, nil, p1)
		
		return false, {
			"Upload of model has too many children assets (Meshes, Textures, etc.) and cannot be processed as is. You need to rearrange the model."
		}
	end
	local AssetIds = {}
	
	for i, _ in T do
		table.insert(AssetIds, i)
		
		if UGCValidationCanPublishRequestPageSizeFastInt <= #AssetIds then
			table.insert(ResolveResults, if #AssetIds == 0 then PromiseModule.resolve() else PromiseModule.new(function(Callback1, Callback)
				-- upvalues: HttpService (upval), AssetIds (copy), RestrictedUserIds (copy), UniverseId (copy), Text (copy), ConstantsModule (upval), Token (copy)
				HttpService:RequestInternal({
					Method = "POST",
					Url = Text,
					Body = HttpService:JSONEncode({
						assetIds = AssetIds,
						restrictedEntities = RestrictedUserIds,
						universeId = UniverseId
					}),
					Headers = {
						[ConstantsModule.ExperienceAuthHeaderKey] = Token,
						[ConstantsModule.ContentType] = ConstantsModule.ApplicationJson
					}
				}):Start(function(p2, p3)
					-- upvalues: HttpService (upval), Callback1 (copy), Callback (copy)
					if p2 and p3.StatusCode == 200 then
						Callback1((HttpService:JSONDecode(p3.Body)))
					else
						Callback()
					end
				end)
			end))
			AssetIds = {}
		end
	end
	if #AssetIds > 0 then
		table.insert(ResolveResults, if #AssetIds == 0 then PromiseModule.resolve() else PromiseModule.new(function(Callback1, Callback)
			-- upvalues: HttpService (upval), AssetIds (copy), RestrictedUserIds (copy), UniverseId (copy), Text (copy), ConstantsModule (upval), Token (copy)
			HttpService:RequestInternal({
				Method = "POST",
				Url = Text,
				Body = HttpService:JSONEncode({
					assetIds = AssetIds,
					restrictedEntities = RestrictedUserIds,
					universeId = UniverseId
				}),
				Headers = {
					[ConstantsModule.ExperienceAuthHeaderKey] = Token,
					[ConstantsModule.ContentType] = ConstantsModule.ApplicationJson
				}
			}):Start(function(p2, p3)
				-- upvalues: HttpService (upval), Callback1 (copy), Callback (copy)
				if p2 and p3.StatusCode == 200 then
					Callback1((HttpService:JSONDecode(p3.Body)))
				else
					Callback()
				end
			end)
		end))
	end
	local v1, v2 = PromiseModule.all(ResolveResults):await()
	
	if not v1 then
		AnalyticsModule.reportFailure(AnalyticsModule.ErrorType.validateAssetCreator_FailedToLoad, nil, p1)
		
		return false, {
			"Failed to load detailed information for model assets. Make sure all model assets exist and try again."
		}
	end
	local IsNotFStringUGCValidationReferenceMeshIdWhitelistForIECModuleMatch = GetFStringUGCValidationReferenceMeshIdWhitelistForIECModule() ~= ""
	local WhitelistIds = if IsNotFStringUGCValidationReferenceMeshIdWhitelistForIECModuleMatch then getWhitelistIds() else {}
	
	for _, Value1 in v2 do
		for i1, Value in pairs(Value1.result) do
			local v3 = if IsNotFStringUGCValidationReferenceMeshIdWhitelistForIECModuleMatch then Value or WhitelistIds[i1] else Value
			
			if not v3 then
				AnalyticsModule.reportFailure(AnalyticsModule.ErrorType.validateAssetCreator_DependencyNotOwnedByCreator, nil, p1)
			end
			local Item = List[i1]
			NewFailureReasonsAccumulator:updateReasons(v3, {
				(string.format("%s.%s ( %s ) being used is not owned by the experience creator or player. You can only publish assets that you own.", Item.instance:GetFullName(), Item.fieldName, i1))
			})
		end
	end
	return NewFailureReasonsAccumulator:getFinalResults()
end