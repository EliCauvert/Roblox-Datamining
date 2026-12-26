-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local PlayButtonMuteToggleModule = require(script.Parent.PlayButtonMuteToggle)
local PlaybackToggleIndicatorLayoutModule = require(script.Parent.PlaybackToggleIndicatorLayout)
local View = FoundationModule.View

return function()
	-- upvalues: ReactModule (copy), View (copy), PlaybackToggleIndicatorLayoutModule (copy), PlayButtonMuteToggleModule (copy)
	return ReactModule.createElement(View, {
		tag = "position-center-center anchor-center-center",
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(PlaybackToggleIndicatorLayoutModule.CIRCLE_SIZE, PlaybackToggleIndicatorLayoutModule.CIRCLE_SIZE),
		ZIndex = PlaybackToggleIndicatorLayoutModule.ZINDEX
	}, {
		MuteToggle = ReactModule.createElement(PlayButtonMuteToggleModule)
	})
end