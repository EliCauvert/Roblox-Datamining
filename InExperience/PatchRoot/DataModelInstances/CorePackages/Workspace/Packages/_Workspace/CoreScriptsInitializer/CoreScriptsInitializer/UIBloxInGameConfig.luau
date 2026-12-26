-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SharedFlagsModule = require(script.Parent.Parent.SharedFlags)
local UIBlox = SharedFlagsModule.UIBlox

return {
	useFoundationButton = true,
	didMountUpdateFullPageModal = true,
	enableTooltipV2HoverControllerReRenderFix = UIBlox.GetFFlagUIBloxEnableTooltipV2HoverControllerReRenderFix(),
	enableTooltipV2BodyFontFix = UIBlox.GetFFlagUIBloxEnableTooltipV2BodyFontFix(),
	enableOpenTypeSupport = SharedFlagsModule.GetFFlagLuaAppEnableOpenTypeSupport(),
	useFoundationToastButtonSizing = UIBlox.FFlagUIBloxToastFoundationButtonSizing,
	useTokenizedShortcutBar = SharedFlagsModule.FFlagEnableConsoleExpControls,
	disableTokenScaling = UIBlox.FFlagUIBloxDisableTokenScaling,
	shareDerivedStyleTokens = UIBlox.FFlagUIBloxShareDerivedStyleTokens
}