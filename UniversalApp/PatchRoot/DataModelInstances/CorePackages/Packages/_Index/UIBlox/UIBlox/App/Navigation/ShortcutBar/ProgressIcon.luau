-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local Parent2 = Parent1.Parent
local ReactModule = require(Parent2.React)
local UseStyleModule = require(Parent1.Core.Style.useStyle)
local ImageSetComponentModule = require(Parent1.Core.ImageSet.ImageSetComponent)
local ImagesModule = require(Parent2.UIBlox.App.ImageSet.Images)
local _ = require(Parent.ImageSet.ImagesTypes)
local _ = require(Parent1.App.Style.StyleTypes)

local function renderHalfCircle(p1, p2)
	-- upvalues: ReactModule (copy), ImageSetComponentModule (copy)
	local IsLeft = p1.isLeft
	local IconDefault = p2.Theme.IconDefault
	local Divider = p2.Theme.Divider
	
	return ReactModule.createElement("Frame", {
		BorderSizePixel = 0,
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		LayoutOrder = p1.layoutOrder,
		Size = UDim2.fromScale(0.5, 1)
	}, {
		CircleImage = ReactModule.createElement(ImageSetComponentModule.Label, {
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(2, 1),
			AnchorPoint = if IsLeft then nil else Vector2.new(0.5, 0),
			Image = p1.progressImage
		}, {
			UIGradient = ReactModule.createElement("UIGradient", {
				Rotation = p1.rotation,
				Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, IconDefault.Color),
					ColorSequenceKeypoint.new(0.499, IconDefault.Color),
					ColorSequenceKeypoint.new(0.5, Divider.Color),
					ColorSequenceKeypoint.new(1, Divider.Color)
				}),
				Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, IconDefault.Transparency),
					NumberSequenceKeypoint.new(0.499, IconDefault.Transparency),
					NumberSequenceKeypoint.new(0.5, Divider.Transparency),
					NumberSequenceKeypoint.new(1, Divider.Transparency)
				})
			})
		})
	})
end

return function(p1)
	-- upvalues: ImagesModule (copy), UseStyleModule (copy), ReactModule (copy), renderHalfCircle (copy), ImageSetComponentModule (copy)
	local Progress = p1.progress
	local IsHolding = p1.isHolding
	local IconHolding = if IsHolding then p1.iconHolding else p1.icon
	local IconsControlsKeysHoldButtonAssetsHoldPressedRadialFill = if IsHolding then ImagesModule["icons/controls/keys/hold_button_assets/hold_Pressed_RadialFill"] else ImagesModule["icons/controls/keys/hold_button_assets/hold_Unpressed_RadialFill"]
	local IconsControlsKeysHoldButtonAssetsHoldPressedArrow = if IsHolding then ImagesModule["icons/controls/keys/hold_button_assets/hold_Pressed_Arrow"] else ImagesModule["icons/controls/keys/hold_button_assets/hold_Unpressed_Arrow"]
	local UseStyleModuleResult = UseStyleModule()
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Progress (copy)
		return Progress:map(function(p2): number
			return (math.clamp((p2 or 0) * 314 + 23, 180, 337))
		end)
	end, { Progress })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: Progress (copy)
		return Progress:map(function(p2): number
			return (math.clamp((p2 or 0) * 314 + 23, 23, 180))
		end)
	end, { Progress })
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: Progress (copy)
		return Progress:map(function(A: number): number
			return if A then math.clamp(0.8 - A * 0.8, 0, 0.8) else 0
		end)
	end, { Progress })
	
	return ReactModule.createElement("Frame", {
		BorderSizePixel = 0,
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1)
	}, {
		Progress = ReactModule.createElement("Frame", {
			BorderSizePixel = 0,
			BackgroundTransparency = 1,
			ZIndex = 1,
			Size = UDim2.fromScale(1, 1)
		}, {
			UIListLayout = ReactModule.createElement("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				FillDirection = Enum.FillDirection.Horizontal,
				VerticalAlignment = Enum.VerticalAlignment.Center
			}),
			Left = renderHalfCircle({
				layoutOrder = 1,
				isLeft = true,
				progressImage = IconsControlsKeysHoldButtonAssetsHoldPressedRadialFill,
				rotation = UseMemoResult
			}, UseStyleModuleResult),
			Right = renderHalfCircle({
				layoutOrder = 2,
				progressImage = IconsControlsKeysHoldButtonAssetsHoldPressedRadialFill,
				rotation = UseMemoResult1
			}, UseStyleModuleResult)
		}),
		Icon = ReactModule.createElement(ImageSetComponentModule.Label, {
			BackgroundTransparency = 1,
			ZIndex = 2,
			Size = UDim2.fromScale(1, 1),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Image = IconHolding,
			ImageColor3 = UseStyleModuleResult.Theme.IconEmphasis.Color,
			ImageTransparency = UseMemoResult2
		}),
		Arrow = ReactModule.createElement(ImageSetComponentModule.Label, {
			ImageTransparency = 0,
			BackgroundTransparency = 1,
			ZIndex = 3,
			Size = UDim2.fromScale(1, 1),
			AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.fromScale(0.5, 0),
			Image = IconsControlsKeysHoldButtonAssetsHoldPressedArrow,
			ImageColor3 = UseStyleModuleResult.Theme.IconEmphasis.Color
		})
	})
end