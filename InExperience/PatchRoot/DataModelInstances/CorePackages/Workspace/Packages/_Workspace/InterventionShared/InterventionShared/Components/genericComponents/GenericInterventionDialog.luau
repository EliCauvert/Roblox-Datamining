-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 11.5ms ]]

local InterventionShared = script:FindFirstAncestor("InterventionShared")
local Parent = InterventionShared.Parent
local VRService = game:GetService("VRService")
local ReactModule = require(Parent.React)
local UseCallbackFunction = ReactModule.useCallback
local UseEffectFunction = ReactModule.useEffect
local UseRefFunction = ReactModule.useRef
local ConstantsModule = require(InterventionShared.Utils.Constants)
local CryoModule = require(Parent.Cryo)
local EvidenceFieldModule = require(InterventionShared.Components.genericComponents.EvidenceField)
local InterventionDialogFooterModule = require(InterventionShared.Components.genericComponents.InterventionDialogFooter)
local InterventionDialogLoadingSkeletonModule = require(InterventionShared.Components.genericComponents.InterventionDialogLoadingSkeleton)
local InterventionAnalyticsModule = require(InterventionShared.InterventionAnalytics)
local LinkingProtocol = require(Parent.LinkingProtocol).LinkingProtocol
local PostDismissInterventionModule = require(InterventionShared.Http.PostDismissIntervention)
local ResponsiveModule = require(Parent.Responsive)
local NotificationModalsManagerModule = require(Parent.NotificationModalsManager)
local _ = require(InterventionShared.Utils.Types)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local FocusNavigableSurfaceIdentifierEnum = require(Parent.FocusNavigationUtils).FocusNavigableSurfaceIdentifierEnum
local FoundationModule = require(Parent.Foundation)
local Badge = FoundationModule.Badge
local BadgeVariant = FoundationModule.Enums.BadgeVariant
local Button = FoundationModule.Button
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local ButtonSize = FoundationModule.Enums.ButtonSize
local Dialog = FoundationModule.Dialog
local DialogSize = FoundationModule.Enums.DialogSize
local Divider = FoundationModule.Divider
local IconName = FoundationModule.Enums.IconName
local IconPosition = FoundationModule.Enums.IconPosition
local IconVariant = FoundationModule.Enums.IconVariant
local Text = FoundationModule.Text
local View = FoundationModule.View
local Images = require(Parent.FoundationImages).Images
local UseInterventionFocusRootModule = require(InterventionShared.Hooks.useInterventionFocusRoot)
local UseInterventionPlacementModule = require(InterventionShared.Hooks.useInterventionPlacement)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UsePreferredInputFunction = ResponsiveModule.usePreferredInput
local UseSinkCoreShortcutsModule = require(InterventionShared.Hooks.useSinkCoreShortcuts)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseWebViewModule = require(InterventionShared.Hooks.useWebView)
local FFlagInterventionDialogBlockExperienceInputModule = require(InterventionShared.Flags.FFlagInterventionDialogBlockExperienceInput)
local FFlagUFRSupportDisclaimerVariantModule = require(InterventionShared.Flags.FFlagUFRSupportDisclaimerVariant)
local IconsActionsAccept = Images["icons/actions/accept"]

local function getNonEmptyString(DsaMessage) --[[ Line: 92 | Recovered 7 calls inlined by the compiler ]]
	return if DsaMessage == "" then nil else DsaMessage
end

return ReactModule.memo(function(p1)
	-- upvalues: UseTokensFunction (copy), UseRefFunction (copy), UseInterventionPlacementModule (copy), UseLocalizationFunction (copy), ConstantsModule (copy), UsePreferredInputFunction (copy), ResponsiveModule (copy), UrlBuilder (copy), UseWebViewModule (copy), LinkingProtocol (copy), UseInterventionFocusRootModule (copy), FocusNavigableSurfaceIdentifierEnum (copy), FFlagInterventionDialogBlockExperienceInputModule (copy), UseSinkCoreShortcutsModule (copy), UseEffectFunction (copy), InterventionAnalyticsModule (copy), UseCallbackFunction (copy), PostDismissInterventionModule (copy), NotificationModalsManagerModule (copy), IconsActionsAccept (copy), VRService (copy), ReactModule (copy), Text (copy), View (copy), Divider (copy), EvidenceFieldModule (copy), Badge (copy), BadgeVariant (copy), IconName (copy), IconPosition (copy), IconVariant (copy), CryoModule (copy), Button (copy), ButtonVariant (copy), ButtonSize (copy), Dialog (copy), DialogSize (copy), InterventionDialogLoadingSkeletonModule (copy), InterventionDialogFooterModule (copy), FFlagUFRSupportDisclaimerVariantModule (copy), getNonEmptyString (copy)
	local UseTokensResult = UseTokensFunction()
	local InterventionId = p1.interventionId
	local NonEmptyString = getNonEmptyString(InterventionId)
	local DsaMessage = p1.dsaMessage
	local NonEmptyString1 = getNonEmptyString(DsaMessage)
	local Evidence = p1.evidence
	local NonEmptyString2 = getNonEmptyString(Evidence)
	local FormattedEndDate = p1.formattedEndDate
	local NonEmptyString3 = getNonEmptyString(FormattedEndDate)
	local UserNote = p1.userNote
	local NonEmptyString4 = getNonEmptyString(UserNote)
	local ViolationReason = p1.violationReason
	local NonEmptyString5 = getNonEmptyString(ViolationReason)
	local ViolationUid = p1.violationUid
	local NonEmptyString6 = getNonEmptyString(ViolationUid)
	local UseRefResult = UseRefFunction(DateTime.now().UnixTimestampMillis)
	local UseInterventionPlacementModuleResult = UseInterventionPlacementModule()
	local UseLocalizationResult = UseLocalizationFunction(ConstantsModule.localizationKeys)
	local IsUsePreferredInputResultMatch = UsePreferredInputFunction() == ResponsiveModule.Input.Directional
	local ViolationResult = if NonEmptyString6 then UrlBuilder.static.safetyDashboard.violation({ id = NonEmptyString6 }) else UrlBuilder.static.safetyDashboard.violations()
	local UseWebViewModuleResult = UseWebViewModule(ViolationResult, UseLocalizationResult.AccountStatusTitleText)
	local Default = LinkingProtocol.default
	local UseInterventionFocusRootModuleResult = UseInterventionFocusRootModule({
		isAutoFocusRoot = true,
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ModerationOverlay
	})
	
	if FFlagInterventionDialogBlockExperienceInputModule then
		UseSinkCoreShortcutsModule(UseInterventionPlacementModuleResult == ConstantsModule.InterventionPlacementType.InExperience)
	end
	UseEffectFunction(function()
		-- upvalues: InterventionAnalyticsModule (upval), p1 (copy), UseInterventionPlacementModuleResult (copy), UseRefResult (copy)
		InterventionAnalyticsModule.sendAnalyticsEvent(InterventionAnalyticsModule.TelemetryConfigs.DialogRendered, {
			eventType = InterventionAnalyticsModule.Constants.EventTypes.ModalAppeared,
			interventionType = p1.interventionTypeForAnalytics,
			placement = UseInterventionPlacementModuleResult,
			renderedTimestamp = UseRefResult.current,
			eventId = p1.eventId,
			evidence = p1.evidence,
			duration = p1.durationForAnalytics,
			acknowledgeable = p1.acknowledgeable,
			abuseVector = p1.abuseVectorForAnalytics
		})
	end, { UseRefResult })
	local UseCallbackResult = UseCallbackFunction(function()
		-- upvalues: p1 (copy), NonEmptyString (copy), PostDismissInterventionModule (upval), InterventionAnalyticsModule (upval), UseInterventionPlacementModuleResult (copy), UseRefResult (copy)
		if p1.acknowledgeable and NonEmptyString then
			local Flag = false
			PostDismissInterventionModule(NonEmptyString):andThen(function(_)
				-- upvalues: Flag (ref), InterventionAnalyticsModule (upval), p1 (upval), UseInterventionPlacementModuleResult (upval), UseRefResult (upval)
				Flag = true
				InterventionAnalyticsModule.sendAnalyticsEvent(InterventionAnalyticsModule.TelemetryConfigs.DialogInterventionDismissSuccess, {
					eventType = InterventionAnalyticsModule.Constants.EventTypes.DialogInterventionDismissSuccess,
					interventionType = p1.interventionTypeForAnalytics,
					placement = UseInterventionPlacementModuleResult,
					renderedTimestamp = UseRefResult.current,
					eventId = p1.eventId,
					acknowledgeable = p1.acknowledgeable,
					abuseVector = p1.abuseVectorForAnalytics
				})
				
				if p1.onAcknowledgementSuccess then
					p1.onAcknowledgementSuccess()
				end
			end):catch(function(Err)
				-- upvalues: InterventionAnalyticsModule (upval), p1 (upval), UseInterventionPlacementModuleResult (upval), UseRefResult (upval), Flag (ref)
				InterventionAnalyticsModule.sendAnalyticsEvent(InterventionAnalyticsModule.TelemetryConfigs.DialogInterventionDismissFailed, {
					eventType = InterventionAnalyticsModule.Constants.EventTypes.DialogInterventionDismissFailed,
					interventionType = p1.interventionTypeForAnalytics,
					placement = UseInterventionPlacementModuleResult,
					renderedTimestamp = UseRefResult.current,
					eventId = p1.eventId,
					error = Err.error,
					acknowledgeable = p1.acknowledgeable,
					abuseVector = p1.abuseVectorForAnalytics
				})
				
				if not Flag and p1.onAcknowledgementFailure then
					p1.onAcknowledgementFailure()
				end
			end)
		end
	end, {
		p1.acknowledgeable, NonEmptyString, p1.interventionTypeForAnalytics,
		UseInterventionPlacementModuleResult, UseRefResult.current, p1.eventId,
		p1.abuseVectorForAnalytics, p1.onAcknowledgementSuccess,
		p1.onAcknowledgementFailure
	})
	local UseCallbackResult1 = UseCallbackFunction(function()
		-- upvalues: InterventionAnalyticsModule (upval), p1 (copy), UseInterventionPlacementModuleResult (copy), UseRefResult (copy), UseCallbackResult (copy)
		InterventionAnalyticsModule.sendAnalyticsEvent(InterventionAnalyticsModule.TelemetryConfigs.DialogCtaClicked, {
			eventType = InterventionAnalyticsModule.Constants.EventTypes.CtaClicked,
			interventionType = p1.interventionTypeForAnalytics,
			placement = UseInterventionPlacementModuleResult,
			renderedTimestamp = UseRefResult.current,
			eventId = p1.eventId,
			acknowledgeable = p1.acknowledgeable,
			abuseVector = p1.abuseVectorForAnalytics
		})
		UseCallbackResult()
		p1.onDismiss()
	end, {
		p1.onDismiss, p1.interventionTypeForAnalytics,
		UseInterventionPlacementModuleResult, UseRefResult.current, p1.eventId,
		p1.abuseVectorForAnalytics, p1.acknowledgeable, NonEmptyString,
		UseCallbackResult, p1.onAcknowledgementSuccess
	})
	local UseCallbackResult2 = UseCallbackFunction(function()
		-- upvalues: InterventionAnalyticsModule (upval), p1 (copy), UseInterventionPlacementModuleResult (copy), UseRefResult (copy), UseCallbackResult (copy), NotificationModalsManagerModule (upval), IconsActionsAccept (upval), UseLocalizationResult (copy), UseTokensResult (copy), VRService (upval), IsUsePreferredInputResultMatch (copy), Default (copy), ViolationResult (copy), UseWebViewModuleResult (copy)
		InterventionAnalyticsModule.sendAnalyticsEvent(InterventionAnalyticsModule.TelemetryConfigs.DialogAppealClicked, {
			eventType = InterventionAnalyticsModule.Constants.EventTypes.AppealClicked,
			interventionType = p1.interventionTypeForAnalytics,
			placement = UseInterventionPlacementModuleResult,
			renderedTimestamp = UseRefResult.current,
			eventId = p1.eventId,
			acknowledgeable = p1.acknowledgeable,
			abuseVector = p1.abuseVectorForAnalytics
		})
		
		if p1.useDetailedLayout and p1.onAppeal then
			p1.onAppeal()
			
			if not p1.shouldOpenAppealsPortal then
				UseCallbackResult()
				p1.onDismiss()
				NotificationModalsManagerModule.SetUIBloxToast({
					iconImage = IconsActionsAccept,
					toastTitle = UseLocalizationResult.TakeALookText,
					toastSubtitle = UseLocalizationResult.FeedbackHelpsText,
					sequenceNumber = DateTime.now().UnixTimestamp,
					iconColorStyle = {
						Transparency = 0,
						Color = UseTokensResult.Color.System.Success.Color3
					}
				})
				
				return
			end
		end
		if VRService.VREnabled or IsUsePreferredInputResultMatch then
			Default:openURL(ViolationResult)
		else
			UseWebViewModuleResult()
		end
	end, {
		UseWebViewModuleResult, Default, VRService.VREnabled,
		IsUsePreferredInputResultMatch, p1.interventionTypeForAnalytics,
		UseInterventionPlacementModuleResult, UseRefResult.current, ViolationResult,
		p1.abuseVectorForAnalytics, p1.acknowledgeable, NonEmptyString, p1.eventId,
		UseLocalizationResult.FeedbackHelpsText, UseLocalizationResult.TakeALookText,
		p1.onAppeal, p1.shouldOpenAppealsPortal, p1.onDismiss, p1.useDetailedLayout,
		UseTokensResult.Color.System.Success.Color3, UseCallbackResult
	})
	local T = {}
	local UseDetailedLayout = p1.useDetailedLayout
	
	if p1.bodyText and p1.bodyText ~= "" then
		T.BodyText = ReactModule.createElement(Text, {
			tag = "auto-xy text-body-medium content-default text-align-x-left text-wrap",
			testId = "dialog-body-text",
			LayoutOrder = 1,
			Text = p1.bodyText
		})
	end
	if UseDetailedLayout then
		local T1 = {}
		local NonEmptyString5_1 = NonEmptyString5 or (NonEmptyString4 or NonEmptyString3)
		
		if NonEmptyString2 then
			T1.EvidenceItem = ReactModule.createElement(View, {
				tag = "size-full-0 auto-y padding-x-medium",
				testId = "dialog-evidence-item",
				LayoutOrder = 1
			}, {
				EvidenceText = ReactModule.createElement(Text, {
					tag = "auto-xy text-body-medium text-align-x-left text-wrap",
					RichText = true,
					Text = NonEmptyString2
				})
			})
			
			if NonEmptyString5_1 then
				T1.DividerBelowEvidence = ReactModule.createElement(Divider, { LayoutOrder = 2 })
			end
		end
		if NonEmptyString5 then
			T1.ReasonItem = ReactModule.createElement(View, {
				tag = "size-full-0 auto-y padding-x-medium",
				testId = "dialog-reason-item",
				LayoutOrder = 3
			}, {
				ReasonField = ReactModule.createElement(EvidenceFieldModule, {
					fieldLabel = UseLocalizationResult.ReasonText,
					fieldValue = NonEmptyString5
				})
			})
		end
		if NonEmptyString4 then
			T1.NoteItem = ReactModule.createElement(View, {
				tag = "size-full-0 auto-y padding-x-medium",
				testId = "dialog-note-item",
				LayoutOrder = 4
			}, {
				NoteText = ReactModule.createElement(EvidenceFieldModule, {
					fieldLabel = UseLocalizationResult.ModeratorNoteLabel,
					fieldValue = NonEmptyString4
				})
			})
		end
		if NonEmptyString3 then
			T1.EndingOnItem = ReactModule.createElement(View, {
				tag = "size-full-0 auto-y row padding-x-medium align-y-center",
				testId = "dialog-ending-on-item",
				LayoutOrder = 5
			}, {
				EndingOnInfo = ReactModule.createElement(View, { tag = "col fill auto-xy", LayoutOrder = 1 }, {
					EvidenceField = ReactModule.createElement(EvidenceFieldModule, {
						hasColon = false,
						fieldLabel = UseLocalizationResult.EndsOnText,
						fieldValue = NonEmptyString3
					})
				}),
				CountdownBadge = ReactModule.createElement(Badge, {
					LayoutOrder = 2,
					text = p1.countdownText or UseLocalizationResult.CompleteText,
					variant = BadgeVariant.Neutral,
					icon = if p1.countdownText then {
						name = IconName.Clock,
						position = IconPosition.Left,
						variant = IconVariant.Filled
					} else nil
				})
			})
		end
		if not CryoModule.isEmpty(T1) then
			T.DetailedList = ReactModule.createElement(View, {
				tag = "size-full-0 auto-y padding-top-xxsmall padding-x-xxsmall padding-bottom-medium",
				testId = "dialog-detailed-list",
				LayoutOrder = 2
			}, ReactModule.createElement(View, {
				tag = "col gap-medium size-full-0 auto-y padding-y-large stroke-standard stroke-default radius-large bg-shift-100"
			}, T1))
		end
	elseif NonEmptyString2 or NonEmptyString5 or p1.isAppealable then
		T.Evidence = ReactModule.createElement(View, {
			tag = "size-full-0 auto-y padding-xxsmall",
			LayoutOrder = 2
		}, {
			ReactModule.createElement(View, {
				tag = "size-full-0 auto-y col gap-small padding-medium radius-medium bg-surface-200 stroke-standard stroke-default"
			}, {
				EvidenceText = NonEmptyString2 and ReactModule.createElement(Text, {
					tag = "auto-xy text-body-medium text-align-x-left text-wrap",
					RichText = true,
					LayoutOrder = 1,
					Text = NonEmptyString2
				}),
				Reason = NonEmptyString5 and ReactModule.createElement(Text, {
					tag = "auto-xy text-body-medium text-align-x-left text-wrap",
					RichText = true,
					LayoutOrder = 2,
					Text = `<b>{UseLocalizationResult.ReasonText}:</b>\n{NonEmptyString5}`
				}),
				AppealButton = p1.isAppealable and ReactModule.createElement(Button, {
					LayoutOrder = 3,
					text = UseLocalizationResult.ReportMistakeText,
					variant = ButtonVariant.Standard,
					size = ButtonSize.XSmall,
					width = UDim.new(1, 0),
					onActivated = UseCallbackResult2
				})
			})
		})
	end
	if NonEmptyString1 and not UseDetailedLayout then
		T.DsaMessage = ReactModule.createElement(Text, {
			tag = "auto-xy text-caption-small content-default text-align-x-left text-wrap",
			LayoutOrder = 3,
			Text = NonEmptyString1
		})
	end
	local Actions = {
		{
			variant = ButtonVariant.Emphasis,
			size = ButtonSize.Small,
			text = UseLocalizationResult.OkText,
			onActivated = UseCallbackResult1
		}
	}
	
	return ReactModule.createElement(Dialog.Root, {
		hasCloseButton = false,
		size = DialogSize.Medium,
		ref = UseInterventionFocusRootModuleResult,
		hasBackdrop = not VRService.VREnabled,
		disablePortal = UseInterventionPlacementModuleResult ~= ConstantsModule.InterventionPlacementType.InExperience
	}, {
		DialogTitle = not p1.isLoading and ReactModule.createElement(Dialog.Title, { text = p1.titleText }),
		DialogContent = ReactModule.createElement(Dialog.Content, if UseDetailedLayout then { LayoutOrder = 2 } else nil, if p1.isLoading then ReactModule.createElement(InterventionDialogLoadingSkeletonModule) else ReactModule.createElement(View, { tag = "size-full-0 auto-y col gap-medium" }, T)),
		DialogFooter = not p1.isLoading and (UseDetailedLayout and ReactModule.createElement(InterventionDialogFooterModule, {
			ctaText = UseLocalizationResult.OkText,
			disclaimerVariant = if FFlagUFRSupportDisclaimerVariantModule then p1.disclaimerVariant else nil,
			dsaMessage = p1.dsaMessage,
			isAppealable = p1.isAppealable,
			onAppealActivated = UseCallbackResult2,
			onCtaActivated = UseCallbackResult1
		})),
		DialogActions = not p1.isLoading and (not UseDetailedLayout and ReactModule.createElement(Dialog.Actions, { actions = Actions }))
	})
end)