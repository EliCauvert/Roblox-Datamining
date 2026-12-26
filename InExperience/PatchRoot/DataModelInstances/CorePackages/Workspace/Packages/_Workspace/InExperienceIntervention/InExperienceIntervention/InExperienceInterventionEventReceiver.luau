-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.7ms ]]

local InExperienceIntervention = script:FindFirstAncestor("InExperienceIntervention")
local Parent = InExperienceIntervention.Parent
local Chat = game:GetService("Chat")
local FeatureRestrictionManager = game:GetService("FeatureRestrictionManager")
local HttpService = game:GetService("HttpService")
local NotificationService = game:GetService("NotificationService")
local ReactModule = require(Parent.React)
local DictationSafetyReminderSignal = require(Parent.InterventionShared).Signals.dictationSafetyReminderSignal
local ExperienceChatInterventionShownSignal = require(Parent.InterventionShared).Signals.experienceChatInterventionShownSignal
local Constants = require(Parent.InterventionShared).Utils.Constants
local DetermineUFRInterventionTypeFunction = require(Parent.InterventionShared).Utils.determineUFRInterventionType
local FeatureRestrictionDisplayDirectSignalModule = require(Parent.UniversalFeatureRestrictions.featureRestrictionDisplayDirectSignal)
local FeatureRestrictionDisplaySignalModule = require(Parent.UniversalFeatureRestrictions.featureRestrictionDisplaySignal)
local GetModerationDetailFunction = require(Parent.InterventionShared).Http.GetModerationDetail
local InExperienceInterventionAnalyticsModule = require(InExperienceIntervention.InExperienceInterventionAnalytics)
local InterventionAnalytics = require(Parent.InterventionShared).InterventionAnalytics
local InterventionTreatmentConfigListModule = require(InExperienceIntervention.InterventionTreatmentConfigs.InterventionTreatmentConfigList)
local InterventionTypes = InterventionAnalytics.Constants.InterventionTypes
local GetFFlagGameJoinTimeoutChatAttemptEnabledFunction = require(Parent.SharedFlags).GetFFlagGameJoinTimeoutChatAttemptEnabled
local FFlagUFRRunUnlessFeatureRestrictedModule = require(Parent.UniversalFeatureRestrictions.FFlagUFRRunUnlessFeatureRestricted)
local FFlagExpChatDictationContinuousSafetyReminder = require(Parent.SharedFlags).FFlagExpChatDictationContinuousSafetyReminder
local FFlagExpChatDictationStopOnSafetyIntervention = require(Parent.SharedFlags).FFlagExpChatDictationStopOnSafetyIntervention

function InExperienceInterventionEventReceiver(p1)
	-- upvalues: ReactModule (copy), NotificationService (copy), Constants (copy), HttpService (copy), InterventionTreatmentConfigListModule (copy), Chat (copy), FFlagExpChatDictationStopOnSafetyIntervention (copy), ExperienceChatInterventionShownSignal (copy), GetFFlagGameJoinTimeoutChatAttemptEnabledFunction (copy), FeatureRestrictionManager (copy), GetModerationDetailFunction (copy), InExperienceInterventionAnalyticsModule (copy), DetermineUFRInterventionTypeFunction (copy), InterventionTypes (copy), FFlagExpChatDictationContinuousSafetyReminder (copy), DictationSafetyReminderSignal (copy), FeatureRestrictionDisplaySignalModule (copy), InterventionAnalytics (copy), FeatureRestrictionDisplayDirectSignalModule (copy), FFlagUFRRunUnlessFeatureRestrictedModule (copy)
	ReactModule.useEffect(function()
		-- upvalues: NotificationService (upval), Constants (upval), HttpService (upval), InterventionTreatmentConfigListModule (upval), p1 (copy), Chat (upval), FFlagExpChatDictationStopOnSafetyIntervention (upval), ExperienceChatInterventionShownSignal (upval), GetFFlagGameJoinTimeoutChatAttemptEnabledFunction (upval), FeatureRestrictionManager (upval), GetModerationDetailFunction (upval), InExperienceInterventionAnalyticsModule (upval), DetermineUFRInterventionTypeFunction (upval), InterventionTypes (upval), FFlagExpChatDictationContinuousSafetyReminder (upval), DictationSafetyReminderSignal (upval), FeatureRestrictionDisplaySignalModule (upval), InterventionAnalytics (upval), FeatureRestrictionDisplayDirectSignalModule (upval), FFlagUFRRunUnlessFeatureRestrictedModule (upval)
		local RobloxEventReceivedConnection = NotificationService.RobloxEventReceived:Connect(function(EventData)
			-- upvalues: Constants (upval), HttpService (upval), InterventionTreatmentConfigListModule (upval), p1 (upval)
			if EventData.namespace == Constants.FEATURE_INTERV_SIGNAL_NAMESPACE then
				local Success, Result = pcall(function()
					-- upvalues: HttpService (upval), EventData (copy)
					return HttpService:JSONDecode(EventData.detail)
				end)
				
				if not Success then return end
				for _, Value in InterventionTreatmentConfigListModule do
					if Value.shouldTriggerEventReceived(Result) then
						Value.onTriggerEventReceived(Result)
					end
					if Value.shouldTriggerVisualTreatment(Result) then
						Value.onTriggerVisualTreatment(p1.uiStateDispatch, Result)
					end
					if Value.shouldTriggerBehavioralTreatment(Result) then
						Value.onTriggerBehavioralTreatment(Result)
					end
				end
			end
		end)
		local TimeoutChatAttemptConnection = Chat.TimeoutChatAttempt:Connect(function(_, EndTime)
			-- upvalues: p1 (upval), Constants (upval), FFlagExpChatDictationStopOnSafetyIntervention (upval), ExperienceChatInterventionShownSignal (upval)
			p1.uiStateDispatch({
				isShown = true,
				type = Constants.UIStateActions.ToggleNotificationDialog,
				treatmentType = Constants.TreatmentType.ChatTimeoutChatAttempt,
				endTime = EndTime
			})
			
			if FFlagExpChatDictationStopOnSafetyIntervention then
				ExperienceChatInterventionShownSignal:fire()
			end
		end)
		local TimeoutChatAttemptConnection1 = if GetFFlagGameJoinTimeoutChatAttemptEnabledFunction() then FeatureRestrictionManager.TimeoutChatAttempt:Connect(function(_, EndTime)
			-- upvalues: p1 (upval), Constants (upval), FFlagExpChatDictationStopOnSafetyIntervention (upval), ExperienceChatInterventionShownSignal (upval)
			p1.uiStateDispatch({
				isShown = true,
				type = Constants.UIStateActions.ToggleNotificationDialog,
				treatmentType = Constants.TreatmentType.ChatTimeoutGameJoin,
				endTime = EndTime
			})
			
			if FFlagExpChatDictationStopOnSafetyIntervention then
				ExperienceChatInterventionShownSignal:fire()
			end
		end) else nil
		local FeatureTimeoutAttemptConnection = FeatureRestrictionManager.FeatureTimeoutAttempt:Connect(function(_, StartTime, Duration, FeatureRestrictionAbuseVector)
			-- upvalues: p1 (upval), Constants (upval), FFlagExpChatDictationStopOnSafetyIntervention (upval), ExperienceChatInterventionShownSignal (upval)
			if FeatureRestrictionAbuseVector == Enum.FeatureRestrictionAbuseVector.ExperienceChat then
				p1.uiStateDispatch({
					isShown = true,
					type = Constants.UIStateActions.ToggleNotificationDialog,
					treatmentType = Constants.TreatmentType.ChatTimeoutChatAttempt,
					endTime = StartTime + Duration
				})
				
				if FFlagExpChatDictationStopOnSafetyIntervention then
					ExperienceChatInterventionShownSignal:fire()
				end
			end
		end)
		local ShowFeatureInterventionDetailsConnection = FeatureRestrictionManager.ShowFeatureInterventionDetails:Connect(function(FeatureRestrictionAbuseVector)
			-- upvalues: GetModerationDetailFunction (upval), Constants (upval), InExperienceInterventionAnalyticsModule (upval), FFlagExpChatDictationStopOnSafetyIntervention (upval), ExperienceChatInterventionShownSignal (upval), DetermineUFRInterventionTypeFunction (upval), InterventionTypes (upval), p1 (upval)
			if FeatureRestrictionAbuseVector == Enum.FeatureRestrictionAbuseVector.ExperienceChat then
				local ModerationDetail = nil
				GetModerationDetailFunction({ abuseVector = Constants.AbuseVectorType.ExperienceChat }):andThen(function(Result)
					-- upvalues: ModerationDetail (ref)
					ModerationDetail = Result
				end):catch(function(Err)
					-- upvalues: InExperienceInterventionAnalyticsModule (upval)
					InExperienceInterventionAnalyticsModule.sendAnalyticsEvent(InExperienceInterventionAnalyticsModule.Constants.EventTypes.GetModerationDetailFailed, nil, DateTime.now().UnixTimestampMillis, nil, nil, nil, Err.error)
				end):await()
				
				if not ModerationDetail then return end
				if not ModerationDetail.acknowledgeable then return end
				if FFlagExpChatDictationStopOnSafetyIntervention then
					ExperienceChatInterventionShownSignal:fire()
				end
				local DetermineUFRInterventionTypeResult = DetermineUFRInterventionTypeFunction(ModerationDetail.punishmentTypeDescription)
				
				if DetermineUFRInterventionTypeResult == InterventionTypes.UFRTimeout then
					p1.uiStateDispatch({
						isShown = true,
						type = Constants.UIStateActions.ToggleNotificationDialog,
						treatmentType = Constants.TreatmentType.ChatTimeoutDialogV2,
						detail = { moderationDetail = ModerationDetail }
					})
				elseif DetermineUFRInterventionTypeResult == InterventionTypes.UFRNudge then
					p1.uiStateDispatch({
						isShown = true,
						type = Constants.UIStateActions.ToggleNotificationDialog,
						treatmentType = Constants.TreatmentType.ChatNudgeDialogV2,
						detail = { moderationDetail = ModerationDetail }
					})
				end
			end
		end)
		local FeatureTimeoutRestoredConnection = FeatureRestrictionManager.FeatureTimeoutRestored:Connect(function(FeatureRestrictionAbuseVector)
			print("FeatureTimeoutRestored - Abuse Vector: ", FeatureRestrictionAbuseVector)
		end)
		local Connection = if FFlagExpChatDictationContinuousSafetyReminder then DictationSafetyReminderSignal:connect(function()
			-- upvalues: p1 (upval), Constants (upval)
			p1.uiStateDispatch({
				isShown = true,
				type = Constants.UIStateActions.ToggleNotificationDialog,
				treatmentType = Constants.TreatmentType.DictationSafetyReminderToast
			})
		end) else nil
		local Connection1 = FeatureRestrictionDisplaySignalModule:connect(function(p2)
			-- upvalues: GetModerationDetailFunction (upval), InterventionAnalytics (upval), Constants (upval), p1 (upval)
			local AbuseVector = p2.abuseVector
			local Options = p2.options
			local ModerationDetail = nil
			GetModerationDetailFunction({ abuseVector = AbuseVector }):andThen(function(Result)
				-- upvalues: ModerationDetail (ref)
				ModerationDetail = Result
			end):catch(function(Err)
				-- upvalues: InterventionAnalytics (upval), Constants (upval), AbuseVector (copy)
				InterventionAnalytics.sendAnalyticsEvent(InterventionAnalytics.TelemetryConfigs.GetModerationDetailFailed, {
					eventType = InterventionAnalytics.Constants.EventTypes.GetModerationDetailFailed,
					placement = Constants.InterventionPlacementType.InExperience,
					renderedTimestamp = DateTime.now().UnixTimestampMillis,
					error = Err.error,
					abuseVector = AbuseVector
				})
			end):await()
			
			if ModerationDetail and next(ModerationDetail) ~= nil then
				p1.uiStateDispatch({
					isShown = true,
					type = Constants.UIStateActions.ToggleNotificationDialog,
					treatmentType = Constants.TreatmentType.UniversalFeatureRestriction,
					detail = {
						moderationDetail = ModerationDetail,
						options = Options,
						abuseVector = AbuseVector
					}
				})
			end
		end)
		local Connection2 = FeatureRestrictionDisplayDirectSignalModule:connect(function(p2)
			-- upvalues: p1 (upval), Constants (upval), FFlagUFRRunUnlessFeatureRestrictedModule (upval)
			local AbuseVector = p2.abuseVector
			local ModerationDetail = p2.moderationDetail
			local Options = p2.options
			
			if not ModerationDetail then return end
			p1.uiStateDispatch({
				isShown = true,
				type = Constants.UIStateActions.ToggleNotificationDialog,
				treatmentType = Constants.TreatmentType.UniversalFeatureRestriction,
				detail = {
					moderationDetail = ModerationDetail,
					options = Options,
					abuseVector = AbuseVector,
					onClosed = p2.onClosed
				}
			})
			
			if FFlagUFRRunUnlessFeatureRestrictedModule and p2.onHandled then
				p2.onHandled()
			end
		end)
		
		return function()
			-- upvalues: RobloxEventReceivedConnection (copy), TimeoutChatAttemptConnection (copy), GetFFlagGameJoinTimeoutChatAttemptEnabledFunction (upval), TimeoutChatAttemptConnection1 (ref), FeatureTimeoutAttemptConnection (copy), ShowFeatureInterventionDetailsConnection (copy), FeatureTimeoutRestoredConnection (copy), Connection (ref), Connection1 (copy), Connection2 (copy)
			RobloxEventReceivedConnection:Disconnect()
			TimeoutChatAttemptConnection:Disconnect()
			
			if GetFFlagGameJoinTimeoutChatAttemptEnabledFunction() then
				TimeoutChatAttemptConnection1:Disconnect()
			end
			FeatureTimeoutAttemptConnection:Disconnect()
			ShowFeatureInterventionDetailsConnection:Disconnect()
			FeatureTimeoutRestoredConnection:Disconnect()
			
			if Connection then
				Connection:disconnect()
			end
			Connection1:disconnect()
			Connection2:disconnect()
		end
	end, {})
	
	return ReactModule.createElement("Frame", { BackgroundTransparency = 1 })
end

return InExperienceInterventionEventReceiver