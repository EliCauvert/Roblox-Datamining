-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseCursorFunction = FoundationModule.Hooks.useCursor
local Config = {
	Size36x36 = "rbxasset://textures/ui/LuaChat/graphic/gr-profile-border-36x36.png",
	Size48x48 = "rbxasset://textures/ui/LuaChat/graphic/gr-profile-border-48x48.png"
}

return function(Frame)
	-- upvalues: Config (copy), UseCursorFunction (copy), ReactModule (copy)
	return ReactModule.createElement("ImageButton", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundColor3 = Frame.circleInteriorBackgroundColor3,
		BackgroundTransparency = Frame.circleInteriorBackgroundTransparency,
		BorderSizePixel = 0,
		Image = "",
		SelectionImageObject = UseCursorFunction(),
		AutoButtonColor = false,
		ClipsDescendants = true,
		[ReactModule.Event.Activated] = Frame.onActivated,
		Selectable = Frame.selectable,
		LayoutOrder = Frame.LayoutOrder
	}, {
		imageMask = ReactModule.createElement("ImageLabel", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 2,
			Image = Config[Frame.overlaySize or "Size36x36"],
			ImageColor3 = Frame.circleColor3,
			ImageTransparency = Frame.circleTransparency,
			Size = UDim2.fromScale(1, 1)
		}, Frame.renderAboveMask)
	}, Frame.children)
end