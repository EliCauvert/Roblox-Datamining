-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local Checkbox = FoundationModule.Checkbox
local View = FoundationModule.View
local UseTokensFunction = FoundationModule.Hooks.useTokens

local function getCaptureContent(p1)
	if typeof(p1) == "Object" then
		return Content.fromObject(p1)
	else
		return Content.none
	end
end

return ReactModule.memo(function(Frame)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), View (copy), Checkbox (copy), FoundationModule (copy)
	local UseTokensResult = UseTokensFunction()
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: Frame (copy)
		Frame.onActivated(Frame.capture)
	end, { Frame.capture, Frame.onActivated })
	local Content1 = nil
	
	if Frame.imageContentEnabled == false then
		Content1 = Content.none
	else
		local Capture = Frame.capture
		Content1 = if typeof(Capture) == "Object" then Content.fromObject(Capture) else Content.none
	end
	return ReactModule.createElement("ImageButton", {
		AutoButtonColor = false,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Image = "",
		ImageContent = Content1,
		LayoutOrder = Frame.LayoutOrder,
		ScaleType = Enum.ScaleType.Crop,
		Size = UDim2.fromScale(1, 1),
		[ReactModule.Event.Activated] = UseResult,
		[ReactModule.Tag] = if Frame.testId == nil then "bg-shift-200" else `bg-shift-200 data-testid={Frame.testId}`
	}, {
		Corner = ReactModule.createElement("UICorner", {
			CornerRadius = UDim.new(0, UseTokensResult.Size.Size_200)
		}),
		SelectedStroke = if Frame.isSelected then ReactModule.createElement("UIStroke", {
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			BorderStrokePosition = Enum.BorderStrokePosition.Inner,
			Color = UseTokensResult.Color.Content.Emphasis.Color3,
			Thickness = UseTokensResult.Stroke.Thick
		}) else nil,
		SelectionOverlay = if Frame.isSelected then ReactModule.createElement(View, { tag = "size-full padding-small", ZIndex = 3 }, {
			SelectedIndicator = ReactModule.createElement(Checkbox, {
				isChecked = true,
				label = "",
				AnchorPoint = Vector2.new(1, 0),
				onActivated = function()
					-- upvalues: UseResult (copy)
					UseResult()
				end,
				Position = UDim2.fromScale(1, 0),
				size = FoundationModule.Enums.InputSize.Small
			})
		}) else nil
	})
end)