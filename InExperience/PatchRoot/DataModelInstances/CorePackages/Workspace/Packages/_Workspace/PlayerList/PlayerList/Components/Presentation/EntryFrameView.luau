-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script.Parent.Parent.Parent.Parent
local ReactModule = require(Parent.React)
local CryoModule = require(Parent.Cryo)
local View = require(Parent.Foundation).View

local function EntryFrameView(p1)
	-- upvalues: ReactModule (copy), View (copy)
	return ReactModule.createElement(View, {
		BackgroundTransparency = 1,
		AutoButtonColor = false,
		Text = "",
		AutoLocalize = false,
		Size = p1.size,
		Selectable = not p1.isTeamFrame,
		Active = not p1.isTeamFrame,
		onActivated = p1.onActivated,
		onStateChanged = p1.onStateChanged,
		ref = p1.forwardRef
	}, {
		BackgroundFrame = ReactModule.createElement("Frame", {
			ZIndex = 0,
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = p1.backgroundStyle.Transparency,
			BackgroundColor3 = p1.backgroundStyle.Color
		}),
		DoubleOverLay = ReactModule.createElement("Frame", {
			ZIndex = 1,
			BorderSizePixel = 0,
			Visible = p1.doubleOverlay,
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = p1.overlayStyle and p1.overlayStyle.Transparency,
			BackgroundColor3 = p1.overlayStyle and p1.overlayStyle.Color
		}),
		OverlayFrame = ReactModule.createElement("Frame", {
			ZIndex = 2,
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = p1.overlayStyle and p1.overlayStyle.Transparency,
			BackgroundColor3 = p1.overlayStyle and p1.overlayStyle.Color
		}, p1.children)
	})
end

return ReactModule.memo((ReactModule.forwardRef(function(p1, ForwardRef)
	-- upvalues: ReactModule (copy), EntryFrameView (copy), CryoModule (copy)
	return ReactModule.createElement(EntryFrameView, CryoModule.Dictionary.join(p1, { forwardRef = ForwardRef }))
end)))