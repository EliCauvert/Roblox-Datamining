-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 12.2ms ]]

local CaptureService = game:GetService("CaptureService")
local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local MomentsCommonModule = require(Parent.MomentsCommon)
local _ = require(Parent.MomentsTypes)
local EventNames = MomentsCommonModule.Analytics.EventNames
local FireAnalyticsEventModule = require(MomentsCreation.Analytics.fireAnalyticsEvent)
local MakeCreationEventFieldsModule = require(MomentsCreation.Analytics.makeCreationEventFields)
local NormalizeMomentMetadataModule = require(MomentsCreation.Utils.normalizeMomentMetadata)
local CompleteMomentUploadModule = require(MomentsCreation.Upload.completeMomentUpload)
local LoggerModule = require(MomentsCreation.Logger)
local FFlagMomentsTextOverlayV2Redesign = require(Parent.MomentsCommon).Flags.FFlagMomentsTextOverlayV2Redesign
local GetFFlagMomentsUseUploadPostAsyncFunction = MomentsCommonModule.Flags.GetFFlagMomentsUseUploadPostAsync
local MomentsPostUploadFailureReasons = game:DefineFastFlag("MomentsPostUploadFailureReasons", false)
local MakePostMetadataModule = require(MomentsCreation.Utils.makePostMetadata)
local FFlagMomentsCreationSessionIdModule = require(MomentsCreation.Flags.FFlagMomentsCreationSessionId)
local FFlagMomentsPostFeedbackListener = require(Parent.SharedFlags).FFlagMomentsPostFeedbackListener
local EnumNameFunction = MakeCreationEventFieldsModule.enumName
local v1 = game
local CaptureServiceUploadUniverseIdOverrideEngineFeature = game:GetEngineFeature("CaptureServiceUploadUniverseIdOverride")
local CaptureServiceStartUploadCoreScriptBypassEngineFeature = game:GetEngineFeature("CaptureServiceStartUploadCoreScriptBypass")
game:DefineFastString("MomentsUploadUniverseId", "8357232245")
game:DefineFastInt("MomentsUploadPollIntervalSeconds", 5)
game:DefineFastInt("MomentsUploadMaxPollAttempts", 120)

local function logValue(LocalId): string --[[ Line: 77 | Recovered 22 calls inlined by the compiler ]]
	-- upvalues: EnumNameFunction (copy)
	return (string.gsub(string.gsub(EnumNameFunction(LocalId) or "nil", "\r", "\\r"), "\n", "\\n"))
end

local function injectUniverseIdOverride(Tbl) --[[ Line: 84 | Recovered 1 call inlined by the compiler ]]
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

return function(Capture, p1, FeedRegistrationInfo, Localizations, UploadStore, ToastStore, FeedStore, MyCreationsStore, CreationSessionId, p2, p3)
	-- upvalues: CaptureService (copy), CaptureServiceUploadUniverseIdOverrideEngineFeature (copy), v1 (copy), NormalizeMomentMetadataModule (copy), LoggerModule (copy), CaptureServiceStartUploadCoreScriptBypassEngineFeature (copy), EnumNameFunction (copy), MomentsCommonModule (copy), FireAnalyticsEventModule (copy), EventNames (copy), GetFFlagMomentsUseUploadPostAsyncFunction (copy), MakePostMetadataModule (copy), FFlagMomentsTextOverlayV2Redesign (copy), MakeCreationEventFieldsModule (copy), FFlagMomentsPostFeedbackListener (copy), CompleteMomentUploadModule (copy), FFlagMomentsCreationSessionIdModule (copy), MomentsPostUploadFailureReasons (copy), MomentsCreation (copy), injectUniverseIdOverride (copy), logValue (copy)
	local p4 = p2 or CaptureService
	local InjectUniverseIdOverrideResult = nil
	
	if CaptureServiceUploadUniverseIdOverrideEngineFeature then
		InjectUniverseIdOverrideResult = injectUniverseIdOverride(p1)
	else
		InjectUniverseIdOverrideResult = p1
	end
	local InjectUniverseIdOverrideResult1 = InjectUniverseIdOverrideResult
	local NormalizeMomentMetadataModuleResult = NormalizeMomentMetadataModule(InjectUniverseIdOverrideResult)
	LoggerModule:debug("event=upload_start CaptureServiceStartUploadCoreScriptBypass={} MomentsUseBackendPostStatusNotification={} localId={} captureType={} sourcePlaceId={} sourceUniverseId={}", logValue(CaptureServiceStartUploadCoreScriptBypassEngineFeature), logValue(true), logValue(Capture.LocalId), logValue(Capture.CaptureType), logValue(Capture.SourcePlaceId), logValue(Capture.SourceUniverseId))
	UploadStore.setUploading()
	ToastStore.triggerToast({
		title = Localizations.publishingTitle,
		text = Localizations.publishingBody
	})
	
	local function publishFields(p5)
		-- upvalues: CreationSessionId (copy)
		p5.creationSessionId = CreationSessionId
		
		return p5
	end
	
	local function fireUploadFailed(p5, GenericFailure) --[[ Line: 145 | Recovered 9 calls inlined by the compiler ]]
		-- upvalues: MomentsCommonModule (upval), Capture (copy), CreationSessionId (copy), FireAnalyticsEventModule (upval), EventNames (upval)
		MomentsCommonModule.Analytics.reportMomentsCreationStep("upload", "failed", GenericFailure)
		p5.localId = tostring(Capture.LocalId)
		p5.creationSessionId = CreationSessionId
		FireAnalyticsEventModule(EventNames.UploadCaptureFailed, p5)
	end
	
	task.spawn(function()
		-- upvalues: GetFFlagMomentsUseUploadPostAsyncFunction (upval), LoggerModule (upval), Capture (copy), EnumNameFunction (upval), MakePostMetadataModule (upval), FFlagMomentsTextOverlayV2Redesign (upval), InjectUniverseIdOverrideResult1 (copy), NormalizeMomentMetadataModuleResult (ref), CreationSessionId (copy), FireAnalyticsEventModule (upval), EventNames (upval), MakeCreationEventFieldsModule (upval), p3 (copy), FFlagMomentsPostFeedbackListener (upval), UploadStore (copy), CompleteMomentUploadModule (upval), ToastStore (copy), FeedStore (copy), MyCreationsStore (copy), Localizations (copy), FFlagMomentsCreationSessionIdModule (upval), MomentsPostUploadFailureReasons (upval), MomentsCreation (upval), MomentsCommonModule (upval), CaptureServiceStartUploadCoreScriptBypassEngineFeature (upval), p4 (copy), FeedRegistrationInfo (copy), fireUploadFailed (copy), logValue (upval)
		if GetFFlagMomentsUseUploadPostAsyncFunction() then
			LoggerModule:debug("event=path_selected path=post_upload localId={}", logValue(Capture.LocalId))
			local PostMetadataModule = MakePostMetadataModule(if FFlagMomentsTextOverlayV2Redesign then InjectUniverseIdOverrideResult1 else NormalizeMomentMetadataModuleResult, Capture, CreationSessionId)
			local EditingFlowMomentPublished = EventNames.EditingFlowMomentPublished
			local CaptureDescriptorFields = MakeCreationEventFieldsModule.makeCaptureDescriptorFields(Capture)
			CaptureDescriptorFields.creationSessionId = CreationSessionId
			FireAnalyticsEventModule(EditingFlowMomentPublished, CaptureDescriptorFields)
			local Success, Result = pcall(function()
				-- upvalues: p3 (upval), PostMetadataModule (copy)
				return (p3 or game:GetService("MomentsService")):CreatePostAsync(PostMetadataModule)
			end)
			
			if Success then
				LoggerModule:debug("event=post_upload_success localId={} assetId={}", logValue(Capture.LocalId), logValue(Result.assetId))
				
				if FFlagMomentsPostFeedbackListener and type(Result.operationId) == "string" and Result.operationId ~= "" then
					local SetCorrelationIdFunction: (any) -> () = UploadStore.setCorrelationId
					
					if SetCorrelationIdFunction ~= nil then
						SetCorrelationIdFunction(Result.operationId)
					end
				end
				CompleteMomentUploadModule(Result.assetId, {
					uploadStore = UploadStore,
					toastStore = ToastStore,
					feedStore = FeedStore,
					myCreationsStore = MyCreationsStore,
					localizations = Localizations,
					onPostedToFeed = function()
						-- upvalues: Result (copy), Capture (upval), EnumNameFunction (upval), FFlagMomentsCreationSessionIdModule (upval), FireAnalyticsEventModule (upval), EventNames (upval), CreationSessionId (upval)
						local Data = {
							assetId = tostring(Result.assetId),
							localId = tostring(Capture.LocalId),
							captureType = EnumNameFunction(Capture.CaptureType)
						}
						
						if FFlagMomentsCreationSessionIdModule and Result.operationId ~= nil and Result.operationId ~= "" then
							Data.correlationId = Result.operationId
						end
						local EditingFlowMomentPostedToFeed = EventNames.EditingFlowMomentPostedToFeed
						Data.creationSessionId = CreationSessionId
						FireAnalyticsEventModule(EditingFlowMomentPostedToFeed, Data)
					end
				})
			else
				LoggerModule:debug("event=post_upload_failed localId={} error={}", logValue(Capture.LocalId), logValue(Result))
				UploadStore.setFailed("GenericFailure")
				ToastStore.triggerToast({
					title = Localizations.failedTitle,
					text = Localizations.failedBody
				})
				local Data = {
					status = "GenericFailure",
					error = tostring(Result),
					captureType = EnumNameFunction(Capture.CaptureType)
				}
				local GenericFailure = if MomentsPostUploadFailureReasons then require(MomentsCreation.Upload.classifyPostUploadError)(Result) else "GenericFailure"
				fireUploadFailed(Data, GenericFailure)
			end
		elseif CaptureServiceStartUploadCoreScriptBypassEngineFeature then
			LoggerModule:debug("event=path_selected path=two_phase localId={}", logValue(Capture.LocalId))
			local Success2, Result2, Result3 = pcall(function()
				-- upvalues: p4 (upval), Capture (upval)
				return p4:StartUploadCaptureAsync(Capture)
			end)
			
			if Success2 then
				LoggerModule:debug("event=start_upload localId={} pcallSuccess=true status={}", logValue(Capture.LocalId), logValue(Result2))
			else
				LoggerModule:debug("event=start_upload localId={} pcallSuccess=false status=pcall_error errorClass={}", logValue(Capture.LocalId), (typeof(Result2)))
			end
			if not Success2 then
				UploadStore.setFailed("StartUploadFailed")
				ToastStore.triggerToast({
					title = Localizations.failedTitle,
					text = Localizations.failedBody
				})
				local Data = {
					status = EnumNameFunction(Result2),
					captureType = EnumNameFunction(Capture.CaptureType)
				}
				Data.status = "StartUploadFailed"
				Data.error = tostring(Result2)
				fireUploadFailed(Data, "StartUploadFailed")
				
				return
			end
			if Result2 == Enum.UploadCaptureResult.Success then
				local Success3, Result4 = pcall(function()
					-- upvalues: p4 (upval), Capture (upval), NormalizeMomentMetadataModuleResult (upval), FeedRegistrationInfo (upval)
					p4:UploadCaptureAndPostMoment(Capture, NormalizeMomentMetadataModuleResult, FeedRegistrationInfo)
				end)
				LoggerModule:debug("event=registration localId={} pcallSuccess={} errorClass={}", logValue(Capture.LocalId), tostring(Success3), if Success3 then "none" else typeof(Result4))
				
				if not Success3 then
					UploadStore.setFailed("RegistrationFailed")
					ToastStore.triggerToast({
						title = Localizations.failedTitle,
						text = Localizations.failedBody
					})
					local Data = {
						status = "RegistrationFailed",
						error = tostring(Result4),
						captureType = EnumNameFunction(Capture.CaptureType)
					}
					fireUploadFailed(Data, "RegistrationFailed")
					
					return
				end
				local EditingFlowMomentPublished = EventNames.EditingFlowMomentPublished
				local CaptureDescriptorFields = MakeCreationEventFieldsModule.makeCaptureDescriptorFields(Capture)
				CaptureDescriptorFields.creationSessionId = CreationSessionId
				FireAnalyticsEventModule(EditingFlowMomentPublished, CaptureDescriptorFields)
				local Flag = false
				local v2 = nil
				local MomentsUploadPollIntervalSecondsFastInt = game:GetFastInt("MomentsUploadPollIntervalSeconds")
				local MomentsUploadMaxPollAttemptsFastInt = game:GetFastInt("MomentsUploadMaxPollAttempts")
				local Result5 = nil
				local Result3_1 = nil
				
				for i = 1, MomentsUploadMaxPollAttemptsFastInt do
					task.wait(MomentsUploadPollIntervalSecondsFastInt)
					local Success4
					Success4, Result5, Result3_1 = pcall(function()
						-- upvalues: p4 (upval), Result3 (copy)
						return p4:CheckUploadCaptureStatusAsync(Result3)
					end)
					local NoFlag: boolean = not Flag or Success4 and Result5 ~= v2
					local NoSuccess4: boolean = not Success4 or Result5 ~= Enum.UploadCaptureResult.UploadPending
					local IsIMatch = i % 6 == 0
					
					if Success4 then
						Flag = true
						v2 = Result5
					end
					if i == 1 or (NoFlag or NoSuccess4 or IsIMatch) then
						if Success4 then
							LoggerModule:debug("event=poll localId={} attempt={} pcallSuccess=true status={} assetId={} heartbeat={}", logValue(Capture.LocalId), tostring(i), logValue(Result5), logValue(Result3_1), (tostring(IsIMatch and not NoFlag)))
						else
							LoggerModule:debug("event=poll localId={} attempt={} pcallSuccess=false status=pcall_error errorClass={}", logValue(Capture.LocalId), tostring(i), (typeof(Result5)))
						end
					end
					if not Success4 then
						UploadStore.setFailed("PollError")
						ToastStore.triggerToast({
							title = Localizations.failedTitle,
							text = Localizations.failedBody
						})
						local Data = {
							status = "PollError",
							error = tostring(Result5),
							captureType = EnumNameFunction(Capture.CaptureType)
						}
						fireUploadFailed(Data, "PollError")
						
						return
					end
					if Result5 == Enum.UploadCaptureResult.Success then
						CompleteMomentUploadModule(Result3_1, {
							uploadStore = UploadStore,
							toastStore = ToastStore,
							feedStore = FeedStore,
							myCreationsStore = MyCreationsStore,
							localizations = Localizations,
							onPostedToFeed = function()
								-- upvalues: FireAnalyticsEventModule (upval), EventNames (upval), Result3_1 (copy), Capture (upval), EnumNameFunction (upval), CreationSessionId (upval)
								FireAnalyticsEventModule(EventNames.EditingFlowMomentPostedToFeed, {
									assetId = tostring(Result3_1),
									localId = tostring(Capture.LocalId),
									captureType = EnumNameFunction(Capture.CaptureType),
									creationSessionId = CreationSessionId
								})
							end
						})
						
						return
					end
					if Result5 == Enum.UploadCaptureResult.UploadPending then
						continue
					elseif Result5 == Enum.UploadCaptureResult.CaptureModerated then
						UploadStore.setFailed("Moderated")
						ToastStore.triggerToast({
							title = Localizations.removedTitle,
							text = Localizations.removedBody
						})
						local Data = {
							status = EnumNameFunction(Result5),
							captureType = EnumNameFunction(Capture.CaptureType)
						}
						fireUploadFailed(Data, EnumNameFunction(Result5))
						
						return
					else
						UploadStore.setFailed((tostring(Result5)))
						ToastStore.triggerToast({
							title = Localizations.failedTitle,
							text = Localizations.failedBody
						})
						local Data = {
							status = EnumNameFunction(Result5),
							captureType = EnumNameFunction(Capture.CaptureType)
						}
						fireUploadFailed(Data, EnumNameFunction(Result5))
						
						return
					end
				end
				LoggerModule:debug("event=poll_timeout localId={} attempts={}", logValue(Capture.LocalId), (tostring(MomentsUploadMaxPollAttemptsFastInt)))
				UploadStore.setFailed("Timeout")
				ToastStore.triggerToast({
					title = Localizations.failedTitle,
					text = Localizations.failedBody
				})
				local Data = {
					status = "Timeout",
					captureType = EnumNameFunction(Capture.CaptureType)
				}
				fireUploadFailed(Data, "Timeout")
			else
				if Result2 == Enum.UploadCaptureResult.CaptureModerated then
					ToastStore.triggerToast({
						title = Localizations.removedTitle,
						text = Localizations.removedBody
					})
				elseif Result2 == Enum.UploadCaptureResult.UploadQuotaReached then
					ToastStore.triggerToast({
						title = Localizations.failedTitle,
						text = Localizations.uploadQuotaReachedBody
					})
				else
					ToastStore.triggerToast({
						title = Localizations.failedTitle,
						text = Localizations.failedBody
					})
				end
				UploadStore.setFailed((tostring(Result2)))
				local Data = {
					status = EnumNameFunction(Result2),
					captureType = EnumNameFunction(Capture.CaptureType)
				}
				fireUploadFailed(Data, EnumNameFunction(Result2))
			end
		else
			LoggerModule:debug("event=path_selected path=fallback localId={}", logValue(Capture.LocalId))
			local Success1, Result1 = pcall(function()
				-- upvalues: p4 (upval), Capture (upval), NormalizeMomentMetadataModuleResult (upval), FeedRegistrationInfo (upval)
				p4:UploadCaptureAndPostMoment(Capture, NormalizeMomentMetadataModuleResult, FeedRegistrationInfo)
			end)
			
			if Success1 then
				local EditingFlowMomentPublished = EventNames.EditingFlowMomentPublished
				local CaptureDescriptorFields = MakeCreationEventFieldsModule.makeCaptureDescriptorFields(Capture)
				CaptureDescriptorFields.creationSessionId = CreationSessionId
				FireAnalyticsEventModule(EditingFlowMomentPublished, CaptureDescriptorFields)
			end
			if Success1 then
				MomentsCommonModule.Analytics.reportMomentsCreationStep("upload", "success")
			else
				UploadStore.setFailed("GenericFailure")
				ToastStore.triggerToast({
					title = Localizations.failedTitle,
					text = Localizations.failedBody
				})
				local Data = {
					error = tostring(Result1),
					captureType = EnumNameFunction(Capture.CaptureType),
					status = "GenericFailure"
				}
				fireUploadFailed(Data, "GenericFailure")
			end
		end
	end)
end