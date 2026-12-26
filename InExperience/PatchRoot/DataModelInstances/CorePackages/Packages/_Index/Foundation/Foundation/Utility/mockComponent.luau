-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local ColorModeModule = require(Foundation.Enums.ColorMode)
local FoundationModule = require(Foundation.Providers.Foundation)
local _ = require(Foundation.Providers.Preferences.PreferencesProvider)
local ViewModule = require(Foundation.Components.View)

return function(p1, Preferences, p2)
	-- upvalues: ReactModule (copy), FoundationModule (copy), ColorModeModule (copy), ViewModule (copy)
	return ReactModule.createElement(FoundationModule, {
		colorMode = p2 or ColorModeModule.Dark,
		preferences = Preferences
	}, {
		Content = ReactModule.createElement(ViewModule, { Size = UDim2.fromScale(1, 1) }, p1)
	})
end