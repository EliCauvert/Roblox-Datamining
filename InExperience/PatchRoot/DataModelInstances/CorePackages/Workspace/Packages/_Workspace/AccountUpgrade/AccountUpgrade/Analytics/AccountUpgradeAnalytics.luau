-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.3ms ]]

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local Parent = AccountUpgrade.Parent
local AuthAnalyticsModule = require(Parent.AuthAnalytics)
local AuthCommonModule = require(Parent.AuthCommon)
local LoggingProtocolModule = require(Parent.LoggingProtocol)
local AccountUpgradeFlowModule = require(AccountUpgrade.AccountUpgradeFlow)
local AccountUpgradeSurfaceModule = require(AccountUpgrade.AccountUpgradeSurface)
local FFlagAccountUpgradeOAuthTelemetryModule = require(AccountUpgrade.Flags.FFlagAccountUpgradeOAuthTelemetry)
local UserGender = AuthCommonModule.Enums.UserGender
local EventStreamConstants = AuthAnalyticsModule.EventStreamConstants
local TelemetryConfigs = AuthAnalyticsModule.TelemetryConfigs
local AuthButtonClickFunction = AuthAnalyticsModule.Events.authButtonClick
local AuthFormInteractionFunction = AuthAnalyticsModule.Events.authFormInteraction
local AuthModalShownFunction = AuthAnalyticsModule.Events.authModalShown
local AuthPageloadFunction = AuthAnalyticsModule.Events.authPageload
local Default = LoggingProtocolModule.default
local ActionType = EventStreamConstants.ActionType
local Context = EventStreamConstants.Context
local Button = EventStreamConstants.Button
local Field = EventStreamConstants.Field
local State = EventStreamConstants.State
local Map = {
	[AccountUpgradeSurfaceModule.Dialog] = EventStreamConstants.Origin.AccountUpgradeOAuthDialog,
	[AccountUpgradeSurfaceModule.FullPage] = EventStreamConstants.Origin.AccountUpgradeOAuthFullPage
}

local function logCounter(AccountUpgradeFailureConfig, Flow, Surface, Unknown) --[[ Line: 44 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: Default (copy)
	Default:logRobloxTelemetryCounter(AccountUpgradeFailureConfig, 1, { flow = Flow, surface = Surface, errorCode = Unknown })
end

return {
	getEventOrigin = function(OAuth, p1)
		-- upvalues: AccountUpgradeFlowModule (copy), Map (copy)
		return if OAuth == AccountUpgradeFlowModule.OAuth then Map[p1] else OAuth
	end,
	reportOpened = function(Flow, Surface)
		-- upvalues: AccountUpgradeFlowModule (copy), FFlagAccountUpgradeOAuthTelemetryModule (copy), AuthPageloadFunction (copy), Context (copy), Map (copy), TelemetryConfigs (copy), Default (copy)
		if Flow == AccountUpgradeFlowModule.OAuth then
			AuthPageloadFunction(Context.AccountUpgrade, if FFlagAccountUpgradeOAuthTelemetryModule then Flow else nil, nil, if Flow == AccountUpgradeFlowModule.OAuth then Map[Surface] else Flow)
			Default:logRobloxTelemetryCounter(TelemetryConfigs.AccountUpgradePageMountConfig, 1, { errorCode = nil, flow = Flow, surface = Surface })
		end
	end,
	reportCloseButtonClicked = function(Flow, Surface)
		-- upvalues: AccountUpgradeFlowModule (copy), Map (copy), FFlagAccountUpgradeOAuthTelemetryModule (copy), AuthButtonClickFunction (copy), Context (copy), Button (copy), AuthModalShownFunction (copy), TelemetryConfigs (copy), Default (copy)
		if Flow == AccountUpgradeFlowModule.OAuth then
			local Entry = if Flow == AccountUpgradeFlowModule.OAuth then Map[Surface] else Flow
			local Flow1 = if FFlagAccountUpgradeOAuthTelemetryModule then Flow else nil
			AuthButtonClickFunction(Context.AccountUpgrade, Button.DismissCornerX, Flow1, nil, nil, Entry)
			AuthModalShownFunction(Context.AccountUpgradeCloseWarning, Flow1, nil, Entry)
			Default:logRobloxTelemetryCounter(TelemetryConfigs.AccountUpgradeCloseButtonClickedConfig, 1, { errorCode = nil, flow = Flow, surface = Surface })
		end
	end,
	reportCloseWarningBack = function(Flow, Surface)
		-- upvalues: AccountUpgradeFlowModule (copy), Map (copy), FFlagAccountUpgradeOAuthTelemetryModule (copy), AuthButtonClickFunction (copy), Context (copy), Button (copy), TelemetryConfigs (copy), Default (copy)
		if Flow == AccountUpgradeFlowModule.OAuth then
			AuthButtonClickFunction(Context.AccountUpgradeCloseWarning, Button.Back, if FFlagAccountUpgradeOAuthTelemetryModule then Flow else nil, nil, nil, if Flow == AccountUpgradeFlowModule.OAuth then Map[Surface] else Flow)
			Default:logRobloxTelemetryCounter(TelemetryConfigs.AccountUpgradeCloseWarningBackButtonClickedConfig, 1, { errorCode = nil, flow = Flow, surface = Surface })
		end
	end,
	reportCloseWarningClose = function(Flow, Surface)
		-- upvalues: AccountUpgradeFlowModule (copy), Map (copy), FFlagAccountUpgradeOAuthTelemetryModule (copy), AuthButtonClickFunction (copy), Context (copy), Button (copy), TelemetryConfigs (copy), Default (copy)
		if Flow == AccountUpgradeFlowModule.OAuth then
			AuthButtonClickFunction(Context.AccountUpgradeCloseWarning, Button.Close, if FFlagAccountUpgradeOAuthTelemetryModule then Flow else nil, nil, nil, if Flow == AccountUpgradeFlowModule.OAuth then Map[Surface] else Flow)
			Default:logRobloxTelemetryCounter(TelemetryConfigs.AccountUpgradeCloseWarningCloseButtonClickedConfig, 1, { errorCode = nil, flow = Flow, surface = Surface })
		end
	end,
	reportBirthdayActivated = function(OAuth, p1)
		-- upvalues: AccountUpgradeFlowModule (copy), Map (copy), AuthFormInteractionFunction (copy), Context (copy), Field (copy), ActionType (copy), State (copy)
		if OAuth == AccountUpgradeFlowModule.OAuth then
			local Entry = if OAuth == AccountUpgradeFlowModule.OAuth then Map[p1] else OAuth
			AuthFormInteractionFunction(Context.AccountUpgrade, Field.Birthday, ActionType.Focus, Entry)
			AuthFormInteractionFunction(Context.AccountUpgrade, Field.BirthdayPicker, State.BirthdayPickerOpened, Entry)
		end
	end,
	reportBirthdayConfirmed = function(OAuth, p1)
		-- upvalues: AccountUpgradeFlowModule (copy), AuthButtonClickFunction (copy), Context (copy), Button (copy), Map (copy)
		if OAuth == AccountUpgradeFlowModule.OAuth then
			AuthButtonClickFunction(Context.AccountUpgrade, Button.ConfirmBirthday, OAuth, nil, nil, if OAuth == AccountUpgradeFlowModule.OAuth then Map[p1] else OAuth)
		end
	end,
	reportBirthdayPickerClosed = function(OAuth, p1)
		-- upvalues: AccountUpgradeFlowModule (copy), AuthFormInteractionFunction (copy), Context (copy), Field (copy), State (copy), Map (copy)
		if OAuth == AccountUpgradeFlowModule.OAuth then
			AuthFormInteractionFunction(Context.AccountUpgrade, Field.BirthdayPicker, State.BirthdayPickerClosedWithoutConfirm, if OAuth == AccountUpgradeFlowModule.OAuth then Map[p1] else OAuth)
		end
	end,
	reportBirthdayPickerAllPicked = function(OAuth, p1)
		-- upvalues: AccountUpgradeFlowModule (copy), AuthFormInteractionFunction (copy), Context (copy), Field (copy), State (copy), Map (copy)
		if OAuth == AccountUpgradeFlowModule.OAuth then
			AuthFormInteractionFunction(Context.AccountUpgrade, Field.BirthdayPicker, State.BirthdayPickerAllPicked, if OAuth == AccountUpgradeFlowModule.OAuth then Map[p1] else OAuth)
		end
	end,
	reportUsernameFocused = function(OAuth, p1)
		-- upvalues: AccountUpgradeFlowModule (copy), AuthFormInteractionFunction (copy), Context (copy), Field (copy), ActionType (copy), Map (copy)
		if OAuth == AccountUpgradeFlowModule.OAuth then
			AuthFormInteractionFunction(Context.AccountUpgrade, Field.Username, ActionType.Focus, if OAuth == AccountUpgradeFlowModule.OAuth then Map[p1] else OAuth)
		end
	end,
	reportUsernameSuggestionSelected = function(OAuth, p1, p2)
		-- upvalues: AccountUpgradeFlowModule (copy), AuthButtonClickFunction (copy), Context (copy), Button (copy), Map (copy)
		if OAuth == AccountUpgradeFlowModule.OAuth then
			AuthButtonClickFunction(Context.AccountUpgrade, Button.UsernameSuggestion, p2, nil, nil, if OAuth == AccountUpgradeFlowModule.OAuth then Map[p1] else OAuth)
		end
	end,
	reportGenderActivated = function(OAuth, p1, Male)
		-- upvalues: AccountUpgradeFlowModule (copy), UserGender (copy), Button (copy), AuthButtonClickFunction (copy), Context (copy), Map (copy)
		if OAuth == AccountUpgradeFlowModule.OAuth then
			AuthButtonClickFunction(Context.AccountUpgrade, if Male == UserGender.Male then Button.GenderMale else Button.GenderFemale, OAuth, nil, nil, if OAuth == AccountUpgradeFlowModule.OAuth then Map[p1] else OAuth)
		end
	end,
	reportLegalLinkActivated = function(OAuth, p1, p2)
		-- upvalues: AccountUpgradeFlowModule (copy), Field (copy), AuthFormInteractionFunction (copy), Context (copy), Map (copy)
		if OAuth == AccountUpgradeFlowModule.OAuth then
			AuthFormInteractionFunction(Context.AccountUpgrade, if p2 == "terms" then Field.TermsOfService else Field.PrivacyPolicy, OAuth, if OAuth == AccountUpgradeFlowModule.OAuth then Map[p1] else OAuth)
		end
	end,
	reportSucceeded = function(Flow, Surface)
		-- upvalues: AccountUpgradeFlowModule (copy), AuthPageloadFunction (copy), Context (copy), State (copy), Map (copy), TelemetryConfigs (copy), Default (copy)
		if Flow == AccountUpgradeFlowModule.OAuth then
			AuthPageloadFunction(Context.AccountUpgrade, State.UpgradeSuccess, nil, if Flow == AccountUpgradeFlowModule.OAuth then Map[Surface] else Flow)
			Default:logRobloxTelemetryCounter(TelemetryConfigs.AccountUpgradeSuccessConfig, 1, { errorCode = nil, flow = Flow, surface = Surface })
		end
	end,
	reportFirstFailure = function(OAuth, Surface, p1)
		-- upvalues: AccountUpgradeFlowModule (copy), AuthPageloadFunction (copy), Context (copy), State (copy), Map (copy), TelemetryConfigs (copy), Default (copy), logCounter (copy)
		if OAuth == AccountUpgradeFlowModule.OAuth then
			AuthPageloadFunction(Context.AccountUpgrade, State.UpgradeFailure, nil, if OAuth == AccountUpgradeFlowModule.OAuth then Map[Surface] else OAuth)
			logCounter(TelemetryConfigs.AccountUpgradeFailureConfig, OAuth, Surface, if p1 == nil then State.Unknown else tostring(p1))
		end
	end,
	reportMarketingConsentShown = function(OAuth, p1, p2)
		-- upvalues: AccountUpgradeFlowModule (copy), AuthFormInteractionFunction (copy), Context (copy), Field (copy), ActionType (copy), Map (copy)
		if OAuth == AccountUpgradeFlowModule.OAuth then
			AuthFormInteractionFunction(Context.AccountUpgrade, Field.MarketingEmailConsent, ActionType.Shown, if OAuth == AccountUpgradeFlowModule.OAuth then Map[p1] else OAuth, p2)
		end
	end,
	reportMarketingConsentToggled = function(OAuth, p1, p2)
		-- upvalues: AccountUpgradeFlowModule (copy), AuthFormInteractionFunction (copy), Context (copy), Field (copy), ActionType (copy), Map (copy)
		if OAuth == AccountUpgradeFlowModule.OAuth then
			AuthFormInteractionFunction(Context.AccountUpgrade, Field.MarketingEmailConsent, ActionType.Click, if OAuth == AccountUpgradeFlowModule.OAuth then Map[p1] else OAuth, p2)
		end
	end,
	reportMarketingConsentSubmitted = function(OAuth, p1, p2)
		-- upvalues: AccountUpgradeFlowModule (copy), AuthFormInteractionFunction (copy), Context (copy), Field (copy), ActionType (copy), Map (copy)
		if OAuth == AccountUpgradeFlowModule.OAuth then
			AuthFormInteractionFunction(Context.AccountUpgrade, Field.MarketingEmailConsent, ActionType.Submit, if OAuth == AccountUpgradeFlowModule.OAuth then Map[p1] else OAuth, p2)
		end
	end,
	reportMarketingConsentAutoOptIn = function(OAuth, p1)
		-- upvalues: AccountUpgradeFlowModule (copy), AuthFormInteractionFunction (copy), Context (copy), Field (copy), ActionType (copy), Map (copy)
		if OAuth == AccountUpgradeFlowModule.OAuth then
			AuthFormInteractionFunction(Context.AccountUpgrade, Field.MarketingEmailAutoOptIn, ActionType.Submit, if OAuth == AccountUpgradeFlowModule.OAuth then Map[p1] else OAuth)
		end
	end,
	reportMarketingConsentWriteSucceeded = function(Flow, Surface)
		-- upvalues: AccountUpgradeFlowModule (copy), TelemetryConfigs (copy), Default (copy)
		if Flow == AccountUpgradeFlowModule.OAuth then
			Default:logRobloxTelemetryCounter(TelemetryConfigs.AccountUpgradeMarketingConsentWriteSuccessConfig, 1, { errorCode = nil, flow = Flow, surface = Surface })
		end
	end,
	reportMarketingConsentWriteFailed = function(Flow, Surface, p1)
		-- upvalues: AccountUpgradeFlowModule (copy), TelemetryConfigs (copy), State (copy), Default (copy), logCounter (copy)
		if Flow == AccountUpgradeFlowModule.OAuth then
			logCounter(TelemetryConfigs.AccountUpgradeMarketingConsentWriteFailureConfig, Flow, Surface, if p1 == nil then State.Unknown else tostring(p1))
		end
	end,
	reportAgreementIdsMissing = function(Flow, Surface)
		-- upvalues: AccountUpgradeFlowModule (copy), TelemetryConfigs (copy), Default (copy)
		if Flow == AccountUpgradeFlowModule.OAuth then
			Default:logRobloxTelemetryCounter(TelemetryConfigs.AccountUpgradeAgreementIdsMissingConfig, 1, { errorCode = nil, flow = Flow, surface = Surface })
		end
	end
}