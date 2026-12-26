-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local CaptureService = game:GetService("CaptureService")
local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local MomentsCommonModule = require(Parent.MomentsCommon)
local _ = require(Parent.MomentsTypes)
local EventNames = MomentsCommonModule.Analytics.EventNames
local FireAnalyticsEventModule = require(MomentsCreation.Analytics.fireAnalyticsEvent)
local MakeCreationEventFieldsModule = require(MomentsCreation.Analytics.makeCreationEventFields)
local NormalizeMomentMetadataModule = require(MomentsCreation.Utils.normalizeMomentMetadata)
local GetFFlagMomentsUseUploadPostAsyncFunction = MomentsCommonModule.Flags.GetFFlagMomentsUseUploadPostAsync
local MakePostMetadataModule = require(MomentsCreation.Utils.makePostMetadata)
local FFlagMomentsCreationSessionIdModule = require(MomentsCreation.Flags.FFlagMomentsCreationSessionId)
local FFlagMomentsCreateMomentOutcomeEventsModule = require(MomentsCreation.Flags.FFlagMomentsCreateMomentOutcomeEvents)
local v1 = game
local CaptureServiceUploadUniverseIdOverrideEngineFeature = game:GetEngineFeature("CaptureServiceUploadUniverseIdOverride")
game:DefineFastString("MomentsUploadUniverseId", "8357232245")

local function injectUniverseIdOverride(Tbl) --[[ Line: 72 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: v1 (copy)
	local GameId: number = v1.GameId
	
	if GameId ~= nil and GameId > 0 then
		return Tbl
	else
		local Copy = table.clone(Tbl)
		Copy.universeIdOverride = tonumber(game:GetFastString("MomentsUploadUniverseId"))
		
		return Copy
	end
end

local function makePublishedFields(Capture, p1) --[[ Line: 85 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: MakeCreationEventFieldsModule (copy)
	local CaptureDescriptorFields = MakeCreationEventFieldsModule.makeCaptureDescriptorFields(Capture)
	
	for i, Value in MakeCreationEventFieldsModule.makeCreationBaseFields(p1) do
		CaptureDescriptorFields[i] = Value
	end
	return CaptureDescriptorFields
end

return function(Capture, p2, FeedRegistrationInfo, p3, p4): boolean
	-- upvalues: CaptureServiceUploadUniverseIdOverrideEngineFeature (copy), v1 (copy), NormalizeMomentMetadataModule (copy), GetFFlagMomentsUseUploadPostAsyncFunction (copy), MakePostMetadataModule (copy), FFlagMomentsCreationSessionIdModule (copy), FFlagMomentsCreateMomentOutcomeEventsModule (copy), FireAnalyticsEventModule (copy), EventNames (copy), MakeCreationEventFieldsModule (copy), CaptureService (copy), injectUniverseIdOverride (copy), makePublishedFields (copy)
	local InjectUniverseIdOverrideResult = nil
	if CaptureServiceUploadUniverseIdOverrideEngineFeature then
		InjectUniverseIdOverrideResult = injectUniverseIdOverride(p2)
	else
		InjectUniverseIdOverrideResult = p2
	end
	local NormalizeMomentMetadataModuleResult = NormalizeMomentMetadataModule(InjectUniverseIdOverrideResult)
	local FFlagMomentsUseUploadPostAsync = GetFFlagMomentsUseUploadPostAsyncFunction()
	local Success = nil
	local Result = nil
	
	if FFlagMomentsUseUploadPostAsync then
		local PostMetadataModule = MakePostMetadataModule(p2, Capture, if FFlagMomentsCreationSessionIdModule then p3 else nil)
		
		if FFlagMomentsCreateMomentOutcomeEventsModule then
			local EditingFlowMomentPublished = EventNames.EditingFlowMomentPublished
			FireAnalyticsEventModule(EditingFlowMomentPublished, makePublishedFields(Capture, p3))
			Success, Result = pcall(function()
				-- upvalues: p4 (copy), PostMetadataModule (copy)
				return (p4 or game:GetService("MomentsService")):CreatePostAsync(PostMetadataModule)
			end)
		else
			Success, Result = pcall(function()
				-- upvalues: p4 (copy), PostMetadataModule (copy)
				(p4 or game:GetService("MomentsService")):CreatePostAsync(PostMetadataModule)
			end)
		end
	else
		Success, Result = pcall(function()
			-- upvalues: CaptureService (upval), Capture (copy), NormalizeMomentMetadataModuleResult (ref), FeedRegistrationInfo (copy)
			CaptureService:UploadCaptureAndPostMoment(Capture, NormalizeMomentMetadataModuleResult, FeedRegistrationInfo)
		end)
	end
	if Success then
		if FFlagMomentsCreateMomentOutcomeEventsModule and FFlagMomentsUseUploadPostAsync then
			local AssetId = if Result == nil then nil else Result.assetId
			local OperationId = if Result == nil then nil else Result.operationId
			local Data = {
				assetId = if AssetId == nil or AssetId == 0 then nil else tostring(AssetId),
				localId = tostring(Capture.LocalId),
				captureType = MakeCreationEventFieldsModule.enumName(Capture.CaptureType)
			}
			
			if FFlagMomentsCreationSessionIdModule and OperationId ~= nil and OperationId ~= "" then
				Data.correlationId = OperationId
			end
			for i1, Value1 in MakeCreationEventFieldsModule.makeCreationBaseFields(p3) do
				Data[i1] = Value1
			end
			FireAnalyticsEventModule(EventNames.EditingFlowMomentPostedToFeed, Data)
			
			return true
		else
			FireAnalyticsEventModule(EventNames.EditingFlowMomentPublished, makePublishedFields(Capture, p3))
			
			return true
		end
	else
		local Data = {
			status = "GenericFailure",
			captureType = MakeCreationEventFieldsModule.enumName(Capture.CaptureType),
			localId = tostring(Capture.LocalId),
			error = tostring(Result)
		}
		
		for i, Value in MakeCreationEventFieldsModule.makeCreationBaseFields(p3) do
			Data[i] = Value
		end
		FireAnalyticsEventModule(EventNames.UploadCaptureFailed, Data)
		
		return false
	end
end