-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local EnablePreferredTextSizeSetting = require(script.Parent.Parent.Parent.Parent.UIBlox.Core.Utility.GetEngineFeatureSafe)("EnablePreferredTextSizeSetting")
local Module = {
	ThemeName = { Dark = "Dark", Light = "Light" },
	FontName = { Gotham = "Gotham", Classic = "Classic" },
	ComicNeueFontFamily = "rbxassetid://127896232205472",
	DeviceType = {
		Desktop = "Desktop",
		Tablet = "Tablet",
		Phone = "Phone",
		Console = "Console",
		VR = "VR",
		Unknown = "Unknown"
	},
	Layout = { ActionBar = { PositionOffset = 24 } }
}
Module.DefaultThemeName = Module.ThemeName.Light
Module.DefaultFontName = Module.FontName.Gotham
Module.DefaultDeviceType = Module.DeviceType.Desktop
Module.DefaultSettings = {
	preferredTransparency = 1,
	reducedMotion = false,
	scale = 1,
	preferredTextSize = if EnablePreferredTextSizeSetting then Enum.PreferredTextSize.Medium else nil
}

return Module