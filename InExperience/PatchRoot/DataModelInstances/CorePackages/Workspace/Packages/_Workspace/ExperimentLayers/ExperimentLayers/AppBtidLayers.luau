-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

game:DefineFastString("LuaAppSignupLayer", "PlayerApp.Signup")
game:DefineFastString("ConsoleSignUpLayer", "Consoles.Signup")
game:DefineFastString("AccountSwitcherLayer", "Accounts.AccountSwitcher")
game:DefineFastString("LuaAppLandingLayer", "PlayerApp.Landing")
game:DefineFastString("LuaAppIosPasswordSavingLayer", "PlayerApp.PasswordSaving.iOS")
game:DefineFastString("LuaAppAuthenticationStylingLayer", "PlayerApp.Authentication.Styling")
game:DefineFastString("AccountRecoveryUILayer", "AccountSecurity.SelfRecovery.RecoveryUI")
game:DefineFastString("ConsumerPlatformsIOSUIRefactor", "ConsumerPlatforms.IOSUIRefactor")
game:DefineFastString("LuaAppUniversalAppAuthEntryLayer", "PlayerApp.UniversalAppAuthEntry")

return {
	LoginLayer = "PlayerApp.Login",
	DefaultThemeLayer = "ConsumerPlatforms.Themes",
	AndroidWidgetLayer = "ConsumerPlatforms.AndroidWidgets",
	DeferredDeeplinkResolutionLayer = "Ads.OffPlatform.DeferredDeeplinkResolution",
	SignupLayer = game:GetFastString("LuaAppSignupLayer"),
	LandingLayer = game:GetFastString("LuaAppLandingLayer"),
	AccountSwitcherLayer = game:GetFastString("AccountSwitcherLayer"),
	ConsoleSignUpLayer = game:GetFastString("ConsoleSignUpLayer"),
	IosPasswordSavingLayer = game:GetFastString("LuaAppIosPasswordSavingLayer"),
	AuthenticationStylingLayer = game:GetFastString("LuaAppAuthenticationStylingLayer"),
	AccountRecoveryUILayer = game:GetFastString("AccountRecoveryUILayer"),
	ConsumerPlatformsIOSUIRefactor = game:GetFastString("ConsumerPlatformsIOSUIRefactor"),
	UniversalAppAuthEntryLayer = game:GetFastString("LuaAppUniversalAppAuthEntryLayer")
}