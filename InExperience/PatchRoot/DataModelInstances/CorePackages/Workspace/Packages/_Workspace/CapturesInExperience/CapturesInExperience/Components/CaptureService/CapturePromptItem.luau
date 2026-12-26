-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local CapturesCommonModule = require(Parent1.CapturesCommon)
local FoundationModule = require(Parent1.Foundation)
local ReactModule = require(Parent1.React)
local Checkbox = FoundationModule.Checkbox
local View = FoundationModule.View
local GetCropSizeFunction = CapturesCommonModule.Utils.getCropSize
local GetFitSizeFunction = CapturesCommonModule.Utils.getFitSize
local FFlagCapturePromptItemUseFitModule = require(Parent.Flags.FFlagCapturePromptItemUseFit)

return function(p1)
	-- upvalues: ReactModule (copy), View (copy), FoundationModule (copy), Checkbox (copy), FFlagCapturePromptItemUseFitModule (copy), GetFitSizeFunction (copy), GetCropSizeFunction (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(Vector2.new(0, 0))
	local UseRefResult = ReactModule.useRef(nil)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(Vector2.new(0, 0))
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: p1 (copy)
		p1.updateSelected(not p1.isSelected)
	end, { p1.isSelected, p1.updateSelected })
	local UseResult1 = ReactModule.useCallback(function(Frame)
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(Frame.AbsoluteSize)
	end, {})
	local UseResult2 = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult (copy), UseStateResult2_1 (copy)
		UseRefResult.current = Current
		UseStateResult2_1(Current.Resolution)
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy)
		return function()
			-- upvalues: UseRefResult (upval)
			if UseRefResult.current then
				UseRefResult.current.Video = ""
			end
		end
	end, {})
	local IsVideoCapture = typeof(p1.content) == "Content" and (p1.content.Object ~= nil and p1.content.Object:IsA("VideoCapture"))
	
	return ReactModule.createElement(View, {
		tag = "clip size-full",
		onAbsoluteSizeChanged = UseResult1
	}, {
		CheckboxOverlay = if p1.showCheckbox then ReactModule.createElement(View, {
			tag = "size-full padding-small",
			ZIndex = 2,
			onActivated = UseResult,
			stateLayer = {
				affordance = FoundationModule.Enums.StateLayerAffordance.None
			}
		}, {
			Checkbox = ReactModule.createElement(Checkbox, {
				label = "",
				AnchorPoint = Vector2.new(1, 0),
				isChecked = p1.isSelected,
				onActivated = UseResult,
				Position = UDim2.fromScale(1, 0)
			})
		}) else nil,
		Image = if IsVideoCapture then nil else ReactModule.createElement("ImageLabel", {
			BackgroundTransparency = 1,
			AnchorPoint = Vector2.new(0.5, 0.5),
			ImageContent = p1.content,
			Position = UDim2.fromScale(0.5, 0.5),
			ScaleType = if FFlagCapturePromptItemUseFitModule then Enum.ScaleType.Fit else Enum.ScaleType.Crop,
			Size = UDim2.fromScale(1, 1)
		}),
		Video = if IsVideoCapture then ReactModule.createElement("VideoFrame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundTransparency = 1,
			Looped = true,
			Playing = true,
			Position = UDim2.fromScale(0.5, 0.5),
			Size = if FFlagCapturePromptItemUseFitModule then GetFitSizeFunction(UseStateResult, UseStateResult1) else GetCropSizeFunction(UseStateResult, UseStateResult1),
			VideoContent = p1.content,
			Volume = 0,
			[ReactModule.Event.Loaded] = UseResult2
		}) else nil
	})
end