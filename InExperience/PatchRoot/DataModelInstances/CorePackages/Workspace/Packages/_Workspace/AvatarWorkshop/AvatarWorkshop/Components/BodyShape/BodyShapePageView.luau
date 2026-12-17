local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local BodyShapeMappingModule = require(script.Parent.BodyShapeMapping)
local BodyShapePadModule = require(script.Parent.BodyShapePad)
local ItemSlotsLayoutContextModule = require(AvatarWorkshop.Components.Layouts.ItemSlotsLayoutContext)
local View = FoundationModule.View
local UseTokensFunction = FoundationModule.Hooks.useTokens
local _Vector2 = Vector2.new(117, 103)
local _Vector2_1 = Vector2.new((180 - _Vector2.X) / 2, 32)
local _Vector2_2 = Vector2.new(34.5, 32)

local function icon(Image, Vector)
	-- upvalues: ReactModule (copy), FoundationModule (copy)
	return ReactModule.createElement(FoundationModule.Image, {
		tag = "content-emphasis",
		Image = Image,
		Size = UDim2.fromOffset(24, 24),
		Position = UDim2.fromOffset(Vector.X, Vector.Y)
	})
end

local function frame(Text, LayoutOrder, p1)
	-- upvalues: ReactModule (copy), View (copy), FoundationModule (copy)
	return ReactModule.createElement(View, {
		tag = "col align-x-center gap-xsmall auto-y",
		Size = UDim2.fromOffset(180, 0),
		LayoutOrder = LayoutOrder
	}, {
		Label = ReactModule.createElement(FoundationModule.Text, {
			tag = "auto-xy text-body-small text-align-x-center content-default",
			LayoutOrder = 1,
			Text = Text
		}),
		Box = ReactModule.createElement(View, { LayoutOrder = 2, Size = UDim2.fromOffset(180, 180) }, p1)
	})
end

return function(p1)
	-- upvalues: ReactModule (copy), ItemSlotsLayoutContextModule (copy), UseTokensFunction (copy), _Vector2_1 (copy), _Vector2 (copy), _Vector2_2 (copy), View (copy), frame (copy), BodyShapePadModule (copy), BodyShapeMappingModule (copy), icon (copy), FoundationModule (copy)
	local UseContextResult = ReactModule.useContext(ItemSlotsLayoutContextModule)
	local UseTokensResult = UseTokensFunction()
	local YDelta = _Vector2_1.Y - 12
	local NewVector = _Vector2_2 + Vector2.new(111, 111) / 2
	
	return ReactModule.createElement(View, { tag = "size-full", testId = "BodyShapePageView" }, {
		Scroll = ReactModule.createElement("ScrollingFrame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			CanvasSize = UDim2.new(),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			ScrollBarThickness = 0,
			[ReactModule.Change.CanvasPosition] = UseContextResult.onContentScrolled
		}, {
			Content = ReactModule.createElement(View, {
				tag = "col align-x-center gap-medium size-full-0 auto-y",
				padding = {
					top = UDim.new(0, UseContextResult.contentInsetTop + UseTokensResult.Padding.Medium),
					bottom = UDim.new(0, UseTokensResult.Padding.Medium),
					left = UDim.new(0, UseTokensResult.Padding.Medium),
					right = UDim.new(0, UseTokensResult.Padding.Medium)
				}
			}, {
				Pads = ReactModule.createElement(View, {
					tag = "row align-x-center size-full-0 auto-y",
					LayoutOrder = 1
				}, {
					BodyType = frame(p1.bodyTypeLabel, 1, {
						Pad = ReactModule.createElement(BodyShapePadModule, {
							backgroundImage = "rbxasset://textures/AvatarEditorImages/Sliders/body-type-slider-background.png",
							testId = "--avatar-workshop-body-type-pad",
							value = p1.bodyTypeValue,
							constrain = BodyShapeMappingModule.clampToTriangle,
							onValueChanged = p1.onBodyTypeChanged,
							onDragEnded = p1.onBodyTypeDragEnded,
							width = _Vector2.X,
							height = _Vector2.Y,
							isDisabled = p1.arePadsDisabled,
							Position = UDim2.fromOffset(_Vector2_1.X, _Vector2_1.Y)
						}),
						Female = icon("icons/menu/body_female", Vector2.new(_Vector2_1.X - 17 - 12, YDelta)),
						Male = icon("icons/menu/body_male", Vector2.new(_Vector2_1.X + _Vector2.X + 17 - 12, YDelta)),
						Neutral = icon("icons/menu/body_neutral", Vector2.new(_Vector2_1.X + _Vector2.X / 2 - 12, _Vector2_1.Y + _Vector2.Y + 17))
					}),
					BodySize = frame(p1.bodySizeLabel, 2, {
						Pad = ReactModule.createElement(BodyShapePadModule, {
							width = 111,
							height = 111,
							testId = "--avatar-workshop-body-size-pad",
							value = p1.bodySizeValue,
							onValueChanged = p1.onBodySizeChanged,
							onDragEnded = p1.onBodySizeDragEnded,
							isDisabled = p1.arePadsDisabled,
							Position = UDim2.fromOffset(_Vector2_2.X, _Vector2_2.Y)
						}),
						Tall = icon("icons/menu/body_tall", Vector2.new(NewVector.X - 12, _Vector2_2.Y - 3 - 24)),
						Short = icon("icons/menu/body_short", Vector2.new(NewVector.X - 12, _Vector2_2.Y + 111 + 3)),
						Thin = icon("icons/menu/body_thin", Vector2.new(_Vector2_2.X - 3 - 24, NewVector.Y - 12)),
						Heavy = icon("icons/menu/body_heavy", Vector2.new(_Vector2_2.X + 111 + 3, NewVector.Y - 12))
					})
				}),
				Divider = ReactModule.createElement(FoundationModule.Divider, { LayoutOrder = 2 }),
				AvatarType = ReactModule.createElement(FoundationModule.Toggle, {
					LayoutOrder = 3,
					testId = "--avatar-workshop-avatar-type-toggle",
					label = p1.avatarTypeLabel,
					isChecked = p1.isR15,
					isDisabled = p1.isAvatarTypeDisabled,
					onActivated = p1.onAvatarTypeToggled
				})
			})
		})
	})
end