local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local MomentsCommonModule = require(Parent.MomentsCommon)
local _ = require(Parent.MomentsTypes)
local PromiseModule = require(Parent.Promise)
local EventNames = MomentsCommonModule.Analytics.EventNames
local FireAnalyticsEventModule = require(MomentsCreation.Analytics.fireAnalyticsEvent)
local MakeCreationEventFieldsModule = require(MomentsCreation.Analytics.makeCreationEventFields)
local CreateAvatarMomentLookModule = require(MomentsCreation.Requests.createAvatarMomentLook)
local MakePostMetadataModule = require(MomentsCreation.Utils.makePostMetadata)
local _ = require(MomentsCreation.Types.CreationFlowTypes)
local FFlagMomentsAvatarPostEmoteNameModule = require(MomentsCreation.Flags.FFlagMomentsAvatarPostEmoteName)
local FFlagMomentsAvatarLookPublishErrors = require(Parent.SharedFlags).FFlagMomentsAvatarLookPublishErrors
local FFlagMomentsAvatarTelemetryParity = require(Parent.SharedFlags).FFlagMomentsAvatarTelemetryParity
local GetAvatarLookPublishErrorMessageKeyModule = require(MomentsCreation.Upload.getAvatarLookPublishErrorMessageKey)

local function _(CreationSessionId)
	local config = { captureType = "avatar" }
	
	if CreationSessionId ~= nil then
		config.creationSessionId = CreationSessionId
	end
	return config
end

local function fireAvatarMomentFailure(p1, Url, CreationSessionId)
	-- upvalues: MakeCreationEventFieldsModule (copy), FFlagMomentsAvatarTelemetryParity (copy), FireAnalyticsEventModule (copy), EventNames (copy), MomentsCommonModule (copy)
	local config = { status = "GenericFailure", error = `{p1}: {Url}` }
	
	for i, value in MakeCreationEventFieldsModule.makeCreationBaseFields(CreationSessionId) do
		config[i] = value
	end
	if FFlagMomentsAvatarTelemetryParity then
		config.captureType = "avatar"
	end
	FireAnalyticsEventModule(EventNames.UploadCaptureFailed, config)
	
	if FFlagMomentsAvatarTelemetryParity then
		MomentsCommonModule.Analytics.reportMomentsCreationStep("upload", "failed", config.status)
	end
end

local function postAvatarMoment(p2, OutfitId, Edits, Description, CreationSessionId, CommentsEnabled, p3): boolean
	-- upvalues: MakePostMetadataModule (copy), FFlagMomentsAvatarPostEmoteNameModule (copy), FFlagMomentsAvatarTelemetryParity (copy), fireAvatarMomentFailure (copy), FireAnalyticsEventModule (copy), EventNames (copy), MomentsCommonModule (copy), MakeCreationEventFieldsModule (copy)
	local PostMetadataModule = MakePostMetadataModule({
		description = Description,
		edits = Edits,
		commentsEnabled = CommentsEnabled
	}, nil, CreationSessionId)
	PostMetadataModule.media = {
		{
			avatar = {
				outfitId = OutfitId,
				cameraData = p2.AvatarPost.cameraData,
				emoteName = if FFlagMomentsAvatarPostEmoteNameModule then p2.SceneSpec.args.emote else nil
			}
		}
	}
	local Success, Result = pcall(function()
		-- upvalues: p3 (copy), FFlagMomentsAvatarTelemetryParity (upval), PostMetadataModule (copy)
		local P10 = p3 or game:GetService("MomentsService")
		
		if FFlagMomentsAvatarTelemetryParity then
			return P10:CreatePostAsync(PostMetadataModule)
		else
			P10:CreatePostAsync(PostMetadataModule)
		end
	end)
	
	if not Success then
		warn(`[MomentsCreation] Avatar Moment post failed: {tostring(Result)}`)
		fireAvatarMomentFailure("AvatarPostFailed", tostring(Result), CreationSessionId)
		
		return false
	end
	if FFlagMomentsAvatarTelemetryParity then
		local config = { captureType = "avatar" }
		
		if CreationSessionId ~= nil then
			config.creationSessionId = CreationSessionId
		end
		if type(Result) == "table" then
			if type(Result.assetId) == "number" and Result.assetId > 0 then
				config.assetId = tostring(Result.assetId)
			end
			if type(Result.operationId) == "string" and Result.operationId ~= "" then
				config.correlationId = Result.operationId
			end
		end
		FireAnalyticsEventModule(EventNames.EditingFlowMomentPostedToFeed, config)
		MomentsCommonModule.Analytics.reportMomentsCreationStep("upload", "success")
	else
		local CreationBaseFields = MakeCreationEventFieldsModule.makeCreationBaseFields(CreationSessionId)
		CreationBaseFields.captureType = "avatar"
		FireAnalyticsEventModule(EventNames.EditingFlowMomentPublished, CreationBaseFields)
	end
	return true
end

return function(p2, Edits, Description, CreationSessionId, CommentsEnabled, p3)
	-- upvalues: FFlagMomentsAvatarTelemetryParity (copy), FireAnalyticsEventModule (copy), EventNames (copy), fireAvatarMomentFailure (copy), PromiseModule (copy), CreateAvatarMomentLookModule (copy), FFlagMomentsAvatarLookPublishErrors (copy), GetAvatarLookPublishErrorMessageKeyModule (copy), postAvatarMoment (copy)
	if FFlagMomentsAvatarTelemetryParity then
		local EditingFlowMomentPublished = EventNames.EditingFlowMomentPublished
		local config = { captureType = "avatar" }
		
		if CreationSessionId ~= nil then
			config.creationSessionId = CreationSessionId
		end
		FireAnalyticsEventModule(EditingFlowMomentPublished, config)
	end
	local Success, Result = pcall(p2.AvatarPost.getLookRequest)
	
	if Success then
		return CreateAvatarMomentLookModule(Result):andThen(function(Result)
			-- upvalues: fireAvatarMomentFailure (upval), CreationSessionId (copy), FFlagMomentsAvatarLookPublishErrors (upval), GetAvatarLookPublishErrorMessageKeyModule (upval), postAvatarMoment (upval), p2 (copy), Edits (copy), Description (copy), CommentsEnabled (copy), p3 (copy)
			if Result.statusCode < 200 or Result.statusCode >= 300 then
				warn(`[MomentsCreation] Avatar Look creation failed with HTTP {Result.statusCode}`)
				fireAvatarMomentFailure("AvatarPostLookCreationFailed", `HTTP {Result.statusCode}`, CreationSessionId)
				
				if FFlagMomentsAvatarLookPublishErrors then
					local AvatarLookPublishErrorMessageKeyModule = GetAvatarLookPublishErrorMessageKeyModule(Result.errorCode)
					
					if AvatarLookPublishErrorMessageKeyModule ~= nil then
						return {
							didPublish = false,
							errorMessageKey = AvatarLookPublishErrorMessageKeyModule
						}
					end
				end
				return false
			elseif Result.outfitId == nil or Result.outfitId <= 0 then
				warn("[MomentsCreation] Avatar Look response is missing a positive outfitId")
				fireAvatarMomentFailure("AvatarPostLookCreationFailed", "MissingPositiveOutfitId", CreationSessionId)
				
				return false
			else
				return (postAvatarMoment(p2, Result.outfitId, Edits, Description, CreationSessionId, CommentsEnabled, p3))
			end
		end):catch(function(Err): boolean
			-- upvalues: fireAvatarMomentFailure (upval), CreationSessionId (copy)
			warn(`[MomentsCreation] Avatar Look request failed: {tostring(Err)}`)
			fireAvatarMomentFailure("AvatarPostLookCreationFailed", tostring(Err), CreationSessionId)
			
			return false
		end)
	else
		warn(`[MomentsCreation] Failed to build Avatar Look request: {tostring(Result)}`)
		fireAvatarMomentFailure("AvatarPostLookCreationFailed", tostring(Result), CreationSessionId)
		
		return PromiseModule.resolve(false)
	end
end