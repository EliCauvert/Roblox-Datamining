-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local InterventionShared = script:FindFirstAncestor("InterventionShared")
local Parent = InterventionShared.Parent
local IXPService = game:GetService("IXPService")
local ReactModule = require(Parent.React)
local UseCallbackFunction = ReactModule.useCallback
local UseEffectFunction = ReactModule.useEffect
local UseRefFunction = ReactModule.useRef
local AppUserLayers = require(Parent.ExperimentLayers).AppUserLayers
local ConstantsModule = require(InterventionShared.Utils.Constants)
local DetermineAppealsStateModule = require(InterventionShared.Utils.determineAppealsState)
local DetermineUFRInterventionTypeModule = require(InterventionShared.Utils.determineUFRInterventionType)
local GenericInterventionDialogModule = require(InterventionShared.Components.genericComponents.GenericInterventionDialog)
local _ = require(InterventionShared.Utils.Types)
local UseParsedBadUtterancesModule = require(InterventionShared.Hooks.useParsedBadUtterances)
local UseRestrictionEndDateInfoModule = require(InterventionShared.Hooks.useRestrictionEndDateInfo)
local FFlagUFRFriendsChatIXPExposureModule = require(InterventionShared.Flags.FFlagUFRFriendsChatIXPExposure)
local FFlagUFRRunUnlessFeatureRestrictedModule = require(Parent.UniversalFeatureRestrictions.FFlagUFRRunUnlessFeatureRestricted)
local FFlagUFRSupportDisclaimerVariantModule = require(InterventionShared.Flags.FFlagUFRSupportDisclaimerVariant)

return ReactModule.memo(function(p1)
	-- upvalues: ConstantsModule (copy), DetermineUFRInterventionTypeModule (copy), UseParsedBadUtterancesModule (copy), UseRestrictionEndDateInfoModule (copy), DetermineAppealsStateModule (copy), UseEffectFunction (copy), FFlagUFRFriendsChatIXPExposureModule (copy), IXPService (copy), AppUserLayers (copy), FFlagUFRRunUnlessFeatureRestrictedModule (copy), UseRefFunction (copy), UseCallbackFunction (copy), ReactModule (copy), GenericInterventionDialogModule (copy), FFlagUFRSupportDisclaimerVariantModule (copy)
	local ModerationDetail = p1.moderationDetail
	local ConsequenceTransparencyMessage = ModerationDetail.consequenceTransparencyMessage
	local InterventionId = ModerationDetail.interventionId
	local Acknowledgeable = ModerationDetail.acknowledgeable
	local BadUtterances = ModerationDetail.badUtterances
	local LabelTranslationKey = ModerationDetail.labelTranslationKey
	local Violation = ModerationDetail.violation
	local MessageToUser = if p1.abuseVector == ConstantsModule.AbuseVectorType.RobloxExperienceKick then ModerationDetail.messageToUser else nil
	local DetermineUFRInterventionTypeModuleResult = DetermineUFRInterventionTypeModule(ModerationDetail.punishmentTypeDescription)
	local UseParsedBadUtterancesModuleResult = UseParsedBadUtterancesModule(BadUtterances or {}, { labelTranslationKey = LabelTranslationKey })
	local Joined = table.concat(UseParsedBadUtterancesModuleResult.textItems, "\n")
	local Joined1 = table.concat(UseParsedBadUtterancesModuleResult.abuseTypes, ", ")
	local UseRestrictionEndDateInfoModuleResult = UseRestrictionEndDateInfoModule(ModerationDetail.endDate)
	local DetermineAppealsStateModuleResult = DetermineAppealsStateModule({
		onAppeal = p1.onAppeal,
		beginDate = ModerationDetail.beginDate,
		endDate = ModerationDetail.endDate,
		acknowledgeable = Acknowledgeable
	})
	UseEffectFunction(function()
		-- upvalues: FFlagUFRFriendsChatIXPExposureModule (upval), p1 (copy), ConstantsModule (upval), IXPService (upval), AppUserLayers (upval)
		if FFlagUFRFriendsChatIXPExposureModule and p1.abuseVector == ConstantsModule.AbuseVectorType.PartyChat and game:GetEngineFeature("EnableLogFlagLinkedUserLayerExposure") then
			IXPService:LogFlagLinkedUserLayerExposure(AppUserLayers.FriendsChatRestrictionUserIDLayer)
		end
		if p1.onShownCallback then
			p1.onShownCallback()
		end
	end, {})
	local v1 = nil
	
	if FFlagUFRRunUnlessFeatureRestrictedModule then
		local UseRefResult = UseRefFunction(false)
		v1 = UseRefResult
		UseEffectFunction(function()
			-- upvalues: p1 (copy), UseRefResult (copy)
			local OnClosedCallbackFunction = p1.onClosedCallback
			UseRefResult.current = false
			
			return function()
				-- upvalues: OnClosedCallbackFunction (copy), UseRefResult (upval)
				if OnClosedCallbackFunction then
					OnClosedCallbackFunction(UseRefResult.current)
				end
			end
		end, { p1.onClosedCallback })
	end
	local UseCallbackResult = UseCallbackFunction(function()
		-- upvalues: FFlagUFRRunUnlessFeatureRestrictedModule (upval), v1 (ref), p1 (copy)
		if FFlagUFRRunUnlessFeatureRestrictedModule and v1 then
			v1.current = true
		end
		p1.onDismiss()
		
		if p1.onDismissCallback then
			p1.onDismissCallback()
		end
	end, {
		p1.onDismiss,
		p1.onDismissCallback,
		if FFlagUFRRunUnlessFeatureRestrictedModule then v1 else nil
	})
	
	return ReactModule.createElement(GenericInterventionDialogModule, {
		useDetailedLayout = true,
		titleText = p1.titleOverride or (ModerationDetail.title or ""),
		bodyText = p1.bodyOverride or (ModerationDetail.body or ""),
		userNote = MessageToUser,
		isAppealable = DetermineAppealsStateModuleResult.isAppealable,
		evidence = Joined,
		violationReason = Joined1,
		onDismiss = UseCallbackResult,
		dsaMessage = ConsequenceTransparencyMessage,
		interventionId = InterventionId,
		acknowledgeable = Acknowledgeable,
		eventId = p1.analyticsEventId or InterventionId,
		interventionTypeForAnalytics = DetermineUFRInterventionTypeModuleResult,
		abuseVectorForAnalytics = p1.abuseVector,
		formattedEndDate = UseRestrictionEndDateInfoModuleResult.formattedEndDate,
		countdownText = UseRestrictionEndDateInfoModuleResult.countdownText,
		onAppeal = p1.onAppeal,
		onAcknowledgementSuccess = p1.onAcknowledgementSuccess,
		onAcknowledgementFailure = p1.onAcknowledgementFailure,
		shouldOpenAppealsPortal = DetermineAppealsStateModuleResult.shouldOpenAppealsPortal,
		disclaimerVariant = if FFlagUFRSupportDisclaimerVariantModule then p1.disclaimerVariant else nil,
		violationUid = if Violation then Violation.uid else nil
	})
end)