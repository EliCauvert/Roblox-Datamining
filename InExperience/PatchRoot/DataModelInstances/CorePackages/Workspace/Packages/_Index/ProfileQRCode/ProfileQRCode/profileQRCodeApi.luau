-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return {
	["jest.config"] = script.Parent["jest.config"],
	FFlagProfileQRCodeGamepadBackFix = require(script.Parent.Flags.FFlagProfileQRCodeGamepadBackFix),
	installReducer = require(script.Parent.Rodux).installReducer,
	ProfileQRCodeEntryPoint = require(script.Parent.Components.ProfileQRCodeEntryPoint),
	RoduxKey = require(script.Parent.Common.Constants).RODUX_KEY,
	TitleKey = require(script.Parent.Common.TextKeys).Title
}