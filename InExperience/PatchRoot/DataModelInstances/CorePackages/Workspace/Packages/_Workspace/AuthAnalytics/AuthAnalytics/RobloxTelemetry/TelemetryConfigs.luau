local LoggingProtocolModule = require(script:FindFirstAncestor("AuthAnalytics").Parent.LoggingProtocol)
local AuthPageMountThrottlingHundredthsPercent = game:DefineFastInt("AuthPageMountThrottlingHundredthsPercent", 0)
local ValidCookieForNoCachedUserThrottlingHundredthsPercent = game:DefineFastInt("ValidCookieForNoCachedUserThrottlingHundredthsPercent", 0)
local AuthButtonClickedThrottlingHundredthsPercent = game:DefineFastInt("AuthButtonClickedThrottlingHundredthsPercent", 0)
local SilentPasskeyUpgradeThrottlingHundredthsPercent = game:DefineFastInt("SilentPasskeyUpgradeThrottlingHundredthsPercent", 0)
local DeepLinkNavigationLockThrottlingHundredthsPercent = game:DefineFastInt("DeepLinkNavigationLockThrottlingHundredthsPercent", 0)
local IosAuthServiceLoginThrottlingHundredthsPercent = game:DefineFastInt("IosAuthServiceLoginThrottlingHundredthsPercent", 0)
local IosAuthServiceHealthCounterThrottlingHundredthsPercent = game:DefineFastInt("IosAuthServiceHealthCounterThrottlingHundredthsPercent", 0)
local KeystoreTelemetryThrottlingHundredthsPercent = game:DefineFastInt("KeystoreTelemetryThrottlingHundredthsPercent", 0)
local TimeToLoginThrottlingHundredthsPercent = game:DefineFastInt("TimeToLoginThrottlingHundredthsPercent", 0)
local AccountUpgradeTelemetryThrottlingHundredthsPercent = game:DefineFastInt("AccountUpgradeTelemetryThrottlingHundredthsPercent", 0)
local AuthEntryIxpTelemetryThrottlingHundredthsPercent = game:DefineFastInt("AuthEntryIxpTelemetryThrottlingHundredthsPercent", 0)
local LoginPasskeyHungRequestThrottlingHundredthsPercent = game:DefineFastInt("LoginPasskeyHungRequestThrottlingHundredthsPercent", 10000)
local List = if game:DefineFastFlag("FixIosAuthServiceCredentialSheetBackends", false) then { LoggingProtocolModule.TelemetryBackends.Counter } else {
	LoggingProtocolModule.TelemetryBackends.Counter,
	LoggingProtocolModule.TelemetryBackends.EventIngest
}
local Backends = { LoggingProtocolModule.TelemetryBackends.EventIngest }

return {
	LandingPageMountTelemetryConfig = {
		eventName = "luaLandingPageMount",
		description = "Report when landing page is mounted.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = AuthPageMountThrottlingHundredthsPercent,
		lastUpdated = { 25, 4, 7 }
	},
	LoginPageMountTelemetryConfig = {
		eventName = "luaLoginPageMount",
		description = "Report when login page is mounted.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = AuthPageMountThrottlingHundredthsPercent,
		lastUpdated = { 25, 4, 14 }
	},
	SignupPageMountTelemetryConfig = {
		eventName = "luaSignupPageMount",
		description = "Report when signup page is mounted.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = AuthPageMountThrottlingHundredthsPercent,
		lastUpdated = { 25, 4, 14 }
	},
	AddAuthMethodPageMountTelemetryConfig = {
		eventName = "luaAddAuthMethodPageMount",
		description = "Report when add auth method page is mounted.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = AuthPageMountThrottlingHundredthsPercent,
		lastUpdated = { 25, 4, 14 }
	},
	ConsoleSSOAttemptedTelemetryConfig = {
		eventName = "luaConsoleSSOAttempted",
		description = "Report when a console SSO attempt is made.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = AuthPageMountThrottlingHundredthsPercent,
		lastUpdated = { 25, 4, 17 }
	},
	SingleSignOnErrorMountTelemetryConfig = {
		eventName = "luaSingleSignOnErrorMount",
		description = "Report when the single sign on error is mounted.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = AuthPageMountThrottlingHundredthsPercent,
		lastUpdated = { 26, 1, 28 }
	},
	ValidCookieForNoCachedUserTelemetryConfig = {
		eventName = "luaValidCookieForNoCachedUser",
		description = "Report when a valid cookie is found for a user that is not cached.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = ValidCookieForNoCachedUserThrottlingHundredthsPercent,
		lastUpdated = { 26, 5, 7 }
	},
	NoCookieForCachedUserTelemetryConfig = {
		eventName = "luaNoCookieForCachedUser",
		description = "Report when a user with a cached user does not have a valid cookie.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = ValidCookieForNoCachedUserThrottlingHundredthsPercent,
		lastUpdated = { 25, 4, 11 }
	},
	LaunchAppThunkInitiatedConfig = {
		eventName = "luaLaunchAppThunkInitiated",
		description = "Report when the launch app thunk is initiated.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = ValidCookieForNoCachedUserThrottlingHundredthsPercent,
		lastUpdated = { 25, 4, 14 }
	},
	LandingLoginButtonClickedConfig = {
		eventName = "luaLandingLoginButtonClicked",
		description = "Report when the landing login button is clicked.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = AuthButtonClickedThrottlingHundredthsPercent,
		lastUpdated = { 25, 4, 14 }
	},
	LandingSignupButtonClickedConfig = {
		eventName = "luaLandingSignupButtonClicked",
		description = "Report when the landing signup button is clicked.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = AuthButtonClickedThrottlingHundredthsPercent,
		lastUpdated = { 25, 4, 14 }
	},
	LogoutButtonClickedConfig = {
		eventName = "luaLogoutButtonClicked",
		description = "Report when the logout button is clicked.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = AuthButtonClickedThrottlingHundredthsPercent,
		lastUpdated = { 25, 4, 14 }
	},
	SilentPasskeyUpgradeAvailableConfig = {
		eventName = "luaSilentPasskeyUpgradeAvailable",
		description = "Report when a device is eligible for a silent passkey upgrade.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = SilentPasskeyUpgradeThrottlingHundredthsPercent,
		lastUpdated = { 25, 10, 22 }
	},
	SilentPasskeyUpgradeAttemptedConfig = {
		eventName = "luaSilentPasskeyUpgradeAttempted",
		description = "Report when a silent passkey upgrade is attempted.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = SilentPasskeyUpgradeThrottlingHundredthsPercent,
		lastUpdated = { 25, 10, 22 }
	},
	SilentPasskeyUpgradeSuccessConfig = {
		eventName = "luaSilentPasskeyUpgradeSuccess",
		description = "Report when a silent passkey upgrade attempt succeeds.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = SilentPasskeyUpgradeThrottlingHundredthsPercent,
		lastUpdated = { 25, 10, 22 }
	},
	SilentPasskeyUpgradeFailureConfig = {
		eventName = "luaSilentPasskeyUpgradeFailure",
		description = "Report when a silent passkey upgrade attempt fails.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = SilentPasskeyUpgradeThrottlingHundredthsPercent,
		lastUpdated = { 25, 10, 22 }
	},
	SilentPasskeyUpgradeNoPasskeyConfig = {
		eventName = "luaSilentPasskeyUpgradeNoPasskey",
		description = "Report when a silent passkey upgrade proceeds because the user does not have a passkey.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = SilentPasskeyUpgradeThrottlingHundredthsPercent,
		lastUpdated = { 26, 1, 12 }
	},
	DeepLinkPendingDueToNavigationLockConfig = {
		eventName = "luaDeepLinkPendingDueToNavigationLock",
		description = "Report when a deeplink is queued because navigation is locked.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = DeepLinkNavigationLockThrottlingHundredthsPercent,
		lastUpdated = { 25, 10, 24 }
	},
	DeepLinkProcessedAfterNavigationUnlockConfig = {
		eventName = "luaDeepLinkProcessedAfterNavigationUnlock",
		description = "Report when a queued deeplink is processed after navigation unlocks.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = DeepLinkNavigationLockThrottlingHundredthsPercent,
		lastUpdated = { 25, 10, 24 }
	},
	SingleSignOnErrorRetryButtonClickedConfig = {
		eventName = "luaSingleSignOnErrorRetryButtonClicked",
		description = "Report when the SSO error screen retry button is clicked.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = AuthButtonClickedThrottlingHundredthsPercent,
		lastUpdated = { 26, 1, 28 }
	},
	LuaLogoutTelemetryConfig = {
		eventName = "LuaLogout",
		description = "Counting logouts by reason.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { "RobloxTelemetryCounter" },
		throttlingPercentage = game:DefineFastInt("LuaLogoutThrottlingHundredthsPercent", 0),
		lastUpdated = { 26, 1, 21 }
	},
	UnauthorizedErrorTelemetryConfig = {
		eventName = "luaUnauthorizedError",
		description = "Report when a unauthorized error is encountered.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = game:DefineFastInt("UnauthorizedErrorThrottlingHundredthsPercent", 0),
		lastUpdated = { 26, 1, 21 }
	},
	IosAuthServiceLoginPasswordSaveAttemptedConfig = {
		eventName = "iosAuthServiceLoginPasswordSaveAttempted",
		description = "Report when save password to iOS Keychain is attempted after login.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = IosAuthServiceLoginThrottlingHundredthsPercent,
		lastUpdated = { 26, 2, 11 }
	},
	IosAuthServiceLoginPasswordSaveSuccessConfig = {
		eventName = "iosAuthServiceLoginPasswordSaveSuccess",
		description = "Report when save password to iOS Keychain succeeds after login.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = IosAuthServiceLoginThrottlingHundredthsPercent,
		lastUpdated = { 26, 2, 11 }
	},
	IosAuthServiceLoginPasswordSaveFailureConfig = {
		eventName = "iosAuthServiceLoginPasswordSaveFailure",
		description = "Report when save password to iOS Keychain fails after login.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = IosAuthServiceLoginThrottlingHundredthsPercent,
		lastUpdated = { 26, 2, 11 }
	},
	IosAuthServiceLoginPasswordSaveSkippedConfig = {
		eventName = "iosAuthServiceLoginPasswordSaveSkipped",
		description = "Report when save password to iOS Keychain is skipped after login.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = IosAuthServiceLoginThrottlingHundredthsPercent,
		lastUpdated = { 26, 2, 11 }
	},
	IosAuthServiceLoginCredentialSheetShownConfig = {
		eventName = "iosAuthServiceLoginCredentialSheetShown",
		description = "Report when the iOS credential sheet is shown during login.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = List,
		throttlingPercentage = IosAuthServiceLoginThrottlingHundredthsPercent,
		lastUpdated = { 26, 2, 11 }
	},
	IosAuthServiceLoginCredentialSheetPasswordSelectedConfig = {
		eventName = "iosAuthServiceLoginCredentialSheetPasswordSelected",
		description = "Report when a user selects a password from the iOS credential sheet during login.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = List,
		throttlingPercentage = IosAuthServiceLoginThrottlingHundredthsPercent,
		lastUpdated = { 26, 2, 11 }
	},
	IosAuthServiceLoginCredentialSheetPasskeySelectedConfig = {
		eventName = "iosAuthServiceLoginCredentialSheetPasskeySelected",
		description = "Report when a user selects a passkey from the iOS credential sheet during login.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = List,
		throttlingPercentage = IosAuthServiceLoginThrottlingHundredthsPercent,
		lastUpdated = { 26, 2, 11 }
	},
	IosAuthServiceLoginCredentialSheetErrorConfig = {
		eventName = "iosAuthServiceLoginCredentialSheetError",
		description = "Report when the iOS credential sheet returns an error during login.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = List,
		throttlingPercentage = IosAuthServiceLoginThrottlingHundredthsPercent,
		lastUpdated = { 26, 2, 11 }
	},
	IosAuthServiceLoginCredentialSheetDismissedConfig = {
		eventName = "iosAuthServiceLoginCredentialSheetDismissed",
		description = "Report when the iOS credential sheet is dismissed without selection during login.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = List,
		throttlingPercentage = IosAuthServiceLoginThrottlingHundredthsPercent,
		lastUpdated = { 26, 2, 11 }
	},
	KeystoreGetCredentialsTelemetryConfig = {
		eventName = "keystoreGetCredentials",
		description = "Counter for keystore get-credentials operations by result.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = KeystoreTelemetryThrottlingHundredthsPercent,
		lastUpdated = { 26, 4, 21 }
	},
	KeystoreAutoLoginTelemetryConfig = {
		eventName = "keystoreAutoLogin",
		description = "Counter for keystore auto-login outcomes by result.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = KeystoreTelemetryThrottlingHundredthsPercent,
		lastUpdated = { 26, 4, 21 }
	},
	KeystoreSaveCredentialsTelemetryConfig = {
		eventName = "keystoreSaveCredentials",
		description = "Counter for keystore save-credentials operations by result.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = KeystoreTelemetryThrottlingHundredthsPercent,
		lastUpdated = { 26, 4, 21 }
	},
	KeystoreDeleteCredentialsTelemetryConfig = {
		eventName = "keystoreDeleteCredentials",
		description = "Counter for keystore delete-credentials operations by reason.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = KeystoreTelemetryThrottlingHundredthsPercent,
		lastUpdated = { 26, 4, 21 }
	},
	KeystoreRedirectTelemetryConfig = {
		eventName = "keystoreRedirect",
		description = "Counter for keystore redirect operations by destination.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = KeystoreTelemetryThrottlingHundredthsPercent,
		lastUpdated = { 26, 4, 21 }
	},
	IosAuthServiceLoginCredentialSheetLoginSuccessConfig = {
		eventName = "iosAuthServiceLoginCredentialSheetLoginSuccess",
		description = "Report when a login attempt using a credential selected from the iOS credential sheet succeeds.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = List,
		throttlingPercentage = IosAuthServiceLoginThrottlingHundredthsPercent,
		lastUpdated = { 26, 6, 23 }
	},
	IosAuthServiceLoginCredentialSheetLoginFailureConfig = {
		eventName = "iosAuthServiceLoginCredentialSheetLoginFailure",
		description = "Report when a login attempt using a credential selected from the iOS credential sheet fails.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = List,
		throttlingPercentage = IosAuthServiceLoginThrottlingHundredthsPercent,
		lastUpdated = { 26, 6, 23 }
	},
	IosAuthServiceLoginCredentialSheetUnavailableConfig = {
		eventName = "iosAuthServiceLoginCredentialSheetUnavailable",
		description = "Report when the iOS credential sheet could not be shown during login because no supported credential types (password or passkey) were available.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = List,
		throttlingPercentage = IosAuthServiceLoginThrottlingHundredthsPercent,
		lastUpdated = { 26, 6, 24 }
	},
	IosAuthServiceLoginCredentialSheetShownEventConfig = {
		eventName = "iosAuthServiceLoginCredentialSheetShown",
		description = "EventStream twin: the iOS credential sheet was shown during login.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = Backends,
		throttlingPercentage = IosAuthServiceLoginThrottlingHundredthsPercent,
		lastUpdated = { 26, 8, 18 }
	},
	IosAuthServiceLoginCredentialSheetPasswordSelectedEventConfig = {
		eventName = "iosAuthServiceLoginCredentialSheetPasswordSelected",
		description = "EventStream twin: a user selected a password from the iOS credential sheet during login.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = Backends,
		throttlingPercentage = IosAuthServiceLoginThrottlingHundredthsPercent,
		lastUpdated = { 26, 8, 18 }
	},
	IosAuthServiceLoginCredentialSheetPasskeySelectedEventConfig = {
		eventName = "iosAuthServiceLoginCredentialSheetPasskeySelected",
		description = "EventStream twin: a user selected a passkey from the iOS credential sheet during login.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = Backends,
		throttlingPercentage = IosAuthServiceLoginThrottlingHundredthsPercent,
		lastUpdated = { 26, 8, 18 }
	},
	IosAuthServiceLoginCredentialSheetErrorEventConfig = {
		eventName = "iosAuthServiceLoginCredentialSheetError",
		description = "EventStream twin: the iOS credential sheet returned an error during login.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = Backends,
		throttlingPercentage = IosAuthServiceLoginThrottlingHundredthsPercent,
		lastUpdated = { 26, 8, 18 }
	},
	IosAuthServiceLoginCredentialSheetDismissedEventConfig = {
		eventName = "iosAuthServiceLoginCredentialSheetDismissed",
		description = "EventStream twin: the iOS credential sheet was dismissed without selection during login.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = Backends,
		throttlingPercentage = IosAuthServiceLoginThrottlingHundredthsPercent,
		lastUpdated = { 26, 8, 18 }
	},
	IosAuthServiceLoginCredentialSheetLoginSuccessEventConfig = {
		eventName = "iosAuthServiceLoginCredentialSheetLoginSuccess",
		description = "EventStream twin: a login using a credential selected from the iOS credential sheet succeeded.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = Backends,
		throttlingPercentage = IosAuthServiceLoginThrottlingHundredthsPercent,
		lastUpdated = { 26, 8, 18 }
	},
	IosAuthServiceLoginCredentialSheetLoginFailureEventConfig = {
		eventName = "iosAuthServiceLoginCredentialSheetLoginFailure",
		description = "EventStream twin: a login using a credential selected from the iOS credential sheet failed.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = Backends,
		throttlingPercentage = IosAuthServiceLoginThrottlingHundredthsPercent,
		lastUpdated = { 26, 8, 18 }
	},
	IosAuthServiceLoginCredentialSheetUnavailableEventConfig = {
		eventName = "iosAuthServiceLoginCredentialSheetUnavailable",
		description = "EventStream twin: the iOS credential sheet could not be shown during login.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = Backends,
		throttlingPercentage = IosAuthServiceLoginThrottlingHundredthsPercent,
		lastUpdated = { 26, 8, 18 }
	},
	IosAuthServiceLoginSuccessConfig = {
		eventName = "iosAuthServiceLoginSuccess",
		description = "iOS Auth Service health: a lua-observed login succeeded.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = IosAuthServiceHealthCounterThrottlingHundredthsPercent,
		lastUpdated = { 26, 6, 24 }
	},
	IosAuthServiceLoginFailureConfig = {
		eventName = "iosAuthServiceLoginFailure",
		description = "iOS Auth Service health: a lua-observed login failed.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = IosAuthServiceHealthCounterThrottlingHundredthsPercent,
		lastUpdated = { 26, 6, 24 }
	},
	IosAuthServiceLoginTwoStepRequiredConfig = {
		eventName = "iosAuthServiceLoginTwoStepRequired",
		description = "iOS Auth Service health: a lua-observed login required two-step verification (2SV/OTP) and is not yet complete.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = IosAuthServiceHealthCounterThrottlingHundredthsPercent,
		lastUpdated = { 26, 6, 24 }
	},
	IosAuthServiceSignupSuccessConfig = {
		eventName = "iosAuthServiceSignupSuccess",
		description = "iOS Auth Service health: a lua-observed signup succeeded.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = IosAuthServiceHealthCounterThrottlingHundredthsPercent,
		lastUpdated = { 26, 6, 24 }
	},
	IosAuthServiceSignupFailureConfig = {
		eventName = "iosAuthServiceSignupFailure",
		description = "iOS Auth Service health: a lua-observed signup failed.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = IosAuthServiceHealthCounterThrottlingHundredthsPercent,
		lastUpdated = { 26, 6, 24 }
	},
	IosAuthServicePasswordSaveSuccessConfig = {
		eventName = "iosAuthServicePasswordSaveSuccess",
		description = "iOS Auth Service health: a lua-observed password save succeeded.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = IosAuthServiceHealthCounterThrottlingHundredthsPercent,
		lastUpdated = { 26, 6, 24 }
	},
	IosAuthServicePasswordSaveFailureConfig = {
		eventName = "iosAuthServicePasswordSaveFailure",
		description = "iOS Auth Service health: a lua-observed password save failed.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = IosAuthServiceHealthCounterThrottlingHundredthsPercent,
		lastUpdated = { 26, 6, 24 }
	},
	TimeToLoginStatConfig = {
		eventName = "luaTimeToLogin",
		description = "Time from credential submission until the Home page becomes interactive, in milliseconds. Tagged with twoStepVerification so attempts that included a human 2SV step can be excluded from latency alerting.",
		links = "https://roblox.atlassian.net/browse/AA-7175",
		backends = { LoggingProtocolModule.TelemetryBackends.Stats },
		throttlingPercentage = TimeToLoginThrottlingHundredthsPercent,
		lastUpdated = { 26, 9, 15 }
	},
	TimeToLoginInvalidDurationConfig = {
		eventName = "luaTimeToLoginInvalidDuration",
		description = "Report when a time-to-login measurement is discarded because the elapsed duration was negative or older than the staleness bound.",
		links = "https://roblox.atlassian.net/browse/AA-7175",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = TimeToLoginThrottlingHundredthsPercent,
		lastUpdated = { 26, 9, 15 }
	},
	AccountUpgradePageMountConfig = {
		eventName = "luaAccountUpgradePageMount",
		description = "Report when the account upgrade form opens.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = AccountUpgradeTelemetryThrottlingHundredthsPercent,
		lastUpdated = { 26, 10, 6 }
	},
	AccountUpgradeCloseButtonClickedConfig = {
		eventName = "luaAccountUpgradeCloseButtonClicked",
		description = "Report when the user presses the X on the account upgrade form.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = AccountUpgradeTelemetryThrottlingHundredthsPercent,
		lastUpdated = { 26, 10, 6 }
	},
	AccountUpgradeCloseWarningBackButtonClickedConfig = {
		eventName = "luaAccountUpgradeCloseWarningBackButtonClicked",
		description = "Report when the user presses Back in the account upgrade close warning.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = AccountUpgradeTelemetryThrottlingHundredthsPercent,
		lastUpdated = { 26, 10, 6 }
	},
	AccountUpgradeCloseWarningCloseButtonClickedConfig = {
		eventName = "luaAccountUpgradeCloseWarningCloseButtonClicked",
		description = "Report when the user presses Close in the account upgrade close warning, which signs them out.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = AccountUpgradeTelemetryThrottlingHundredthsPercent,
		lastUpdated = { 26, 10, 6 }
	},
	AccountUpgradeSuccessConfig = {
		eventName = "luaAccountUpgradeSuccess",
		description = "Report when an account upgrade request succeeds.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = AccountUpgradeTelemetryThrottlingHundredthsPercent,
		lastUpdated = { 26, 10, 6 }
	},
	AccountUpgradeFailureConfig = {
		eventName = "luaAccountUpgradeFailure",
		description = "Report the first failed account upgrade request in each opening of the form. Also tagged with errorCode.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = AccountUpgradeTelemetryThrottlingHundredthsPercent,
		lastUpdated = { 26, 10, 6 }
	},
	AccountUpgradeMarketingConsentWriteSuccessConfig = {
		eventName = "luaAccountUpgradeMarketingConsentWriteSuccess",
		description = "Report when the marketing email consent write succeeds after an account upgrade.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = AccountUpgradeTelemetryThrottlingHundredthsPercent,
		lastUpdated = { 26, 10, 16 }
	},
	AccountUpgradeMarketingConsentWriteFailureConfig = {
		eventName = "luaAccountUpgradeMarketingConsentWriteFailure",
		description = "Report when the marketing email consent write fails after an account upgrade, tagged with the HTTP status code as errorCode.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = AccountUpgradeTelemetryThrottlingHundredthsPercent,
		lastUpdated = { 26, 10, 16 }
	},
	AccountUpgradeAgreementIdsMissingConfig = {
		eventName = "luaAccountUpgradeAgreementIdsMissing",
		description = "Report each Save on the OAuth account upgrade form that sends no agreement IDs while the form shows the agreement text. A Save after a failed upgrade reports again.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = AccountUpgradeTelemetryThrottlingHundredthsPercent,
		lastUpdated = { 26, 11, 12 }
	},
	AuthEntryIxpStatusConfig = {
		eventName = "luaAuthEntryIxpStatus",
		description = "Report the browser-tracker IXP loading status at the moment a pre-login auth surface (landing, login) is navigated to. A status other than Initialized means that surface mounted before its experiments were known and rendered the default.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = AuthEntryIxpTelemetryThrottlingHundredthsPercent,
		lastUpdated = { 26, 11, 5 }
	},
	AuthEntryIxpWaitStatConfig = {
		eventName = "luaAuthEntryIxpWait",
		description = "Time in milliseconds for browser-tracker IXP layers to settle at a pre-login auth surface, tagged with the outcome (alreadyInitialized, initialized, error, timeout, or waitFailed when the wait itself failed) and mode. mode=held: how long navigation was held by the wait beyond the concurrent locale fetch. mode=heldElapsed: the wait's total time, including the part that overlapped the locale fetch; reported alongside every mode=held sample. mode=unheld: the wait is off, and this is the delay the wait would have added, measured from navigation over a longer window than the wait's cap.",
		links = "https://roblox.atlassian.net/wiki/spaces/AUTH/pages/3475702046/Lua+Client-Side+Telemetry+Planning",
		backends = { LoggingProtocolModule.TelemetryBackends.Stats },
		throttlingPercentage = AuthEntryIxpTelemetryThrottlingHundredthsPercent,
		lastUpdated = { 26, 11, 12 }
	},
	LoginV2PasskeyTapInFlightRequestConfig = {
		eventName = "luaLoginV2PasskeyTapInFlightRequest",
		description = "Report a LoginV2 passkey tap that finds a getCredentials request that Android has not answered. Tagged with action (cancelled or blocked), inFlight (mount, mountRetry, tap, or other) and age (lt2s, 2to10s, 10to60s, gte60s, or unknown).",
		links = "https://roblox.atlassian.net/browse/AA-8226",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = LoginPasskeyHungRequestThrottlingHundredthsPercent,
		lastUpdated = { 26, 12, 16 }
	},
	LoginPasskeyRequestResultConfig = {
		eventName = "luaLoginPasskeyRequestResult",
		description = "Report how a login credential request ends. Tagged with request (mount for the automatic request when a login screen opens, mountRetry for the full credential sheet that follows when the device has no device-bound credential, tap for a passkey tap that finds no hung request, tapAfterCancel for the passkey request that a tap sends after it cancels a hung request), surface (loginV1 or loginV2), result (answered when a credential came back, answeredError, timeout, cancelledByTap, or rejected) and error (for answeredError, the CredentialsProtocolErrorCodes name, UNMAPPED, or EMPTY_REPLY; otherwise none). A timeout counts only when the app is still open at the timeout.",
		links = "https://roblox.atlassian.net/browse/AA-8226",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = LoginPasskeyHungRequestThrottlingHundredthsPercent,
		lastUpdated = { 26, 12, 16 }
	}
}