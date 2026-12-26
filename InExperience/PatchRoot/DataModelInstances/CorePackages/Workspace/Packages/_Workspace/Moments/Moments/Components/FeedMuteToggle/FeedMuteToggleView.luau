-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local _ = require(script.Parent.getFeedMuteVariant)
local IconButton = FoundationModule.IconButton
local InputSize = FoundationModule.Enums.InputSize
local View = FoundationModule.View

return function(Frame)
	-- upvalues: ReactModule (copy), IconButton (copy), BuilderIconsModule (copy), InputSize (copy), View (copy)
	local IsPlayButton = Frame.placement == "PlayButton"
	local Element = ReactModule.createElement(IconButton, {
		icon = if Frame.isMuted then BuilderIconsModule.Icon.SpeakerSlash else BuilderIconsModule.Icon.Speaker,
		isCircular = IsPlayButton,
		size = if IsPlayButton then InputSize.Large else InputSize.Medium,
		onActivated = Frame.onActivated,
		LayoutOrder = Frame.LayoutOrder,
		testId = if IsPlayButton then "--moments-feed-mute-toggle" else "--moments-feed-mute-toggle-under-more"
	})
	
	if IsPlayButton then
		return ReactModule.createElement(View, { tag = "auto-xy radius-circle bg-over-media-0" }, { Button = Element })
	else
		return Element
	end
end