local Parent = script:FindFirstAncestor("MomentsCreation").Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local Button = FoundationModule.Button
local HeaderBar = FoundationModule.HeaderBar
local IconButton = FoundationModule.IconButton
local OptionSelectorGroup = FoundationModule.OptionSelectorGroup
local ScrollView = FoundationModule.ScrollView
local SegmentedControl = FoundationModule.SegmentedControl
local Skeleton = FoundationModule.Skeleton
local Slider = FoundationModule.Slider
local Text = FoundationModule.Text
local Toggle = FoundationModule.Toggle
local View = FoundationModule.View
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local FillBehavior = FoundationModule.Enums.FillBehavior
local InputPlacement = FoundationModule.Enums.InputPlacement
local InputSize = FoundationModule.Enums.InputSize
local OptionSelectorGroupSize = FoundationModule.Enums.OptionSelectorGroupSize
local Orientation = FoundationModule.Enums.Orientation
local Radius = FoundationModule.Enums.Radius
local SegmentedControlVariant = FoundationModule.Enums.SegmentedControlVariant
local SpatialLayer = FoundationModule.Enums.SpatialLayer
local Visibility = FoundationModule.Enums.Visibility
local UseTokensFunction = FoundationModule.Hooks.useTokens
local _NumberRange = NumberRange.new(0, 1)

local function SectionHeading(p1)
	-- upvalues: ReactModule (copy), Text (copy)
	return ReactModule.createElement(Text, {
		tag = "auto-xy text-title-medium content-emphasis",
		LayoutOrder = p1.layoutOrder,
		Text = p1.text
	})
end

return function(p1)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), View (copy), HeaderBar (copy), SpatialLayer (copy), IconButton (copy), BuilderIconsModule (copy), InputSize (copy), ButtonVariant (copy), Text (copy), Button (copy), SectionHeading (copy), SegmentedControl (copy), SegmentedControlVariant (copy), FillBehavior (copy), OptionSelectorGroup (copy), Orientation (copy), OptionSelectorGroupSize (copy), Slider (copy), _NumberRange (copy), Visibility (copy), Toggle (copy), InputPlacement (copy), Skeleton (copy), Radius (copy), ScrollView (copy)
	local UseTokensResult = UseTokensFunction()
	local Strings = p1.strings
	local UseStateResult, UseStateResult2 = ReactModule.useState(0)
	local UseResult = ReactModule.useCallback(function(SelectedMode)
		-- upvalues: p1 (copy), UseStateResult2 (copy)
		if SelectedMode == nil or SelectedMode == p1.selectedMode then
			UseStateResult2(function(p2: number): number
				return p2 + 1
			end)
			
			return
		else
			p1.onModeSelected(SelectedMode)
		end
	end, { p1.selectedMode, p1.onModeSelected })
	local Element = if p1.status == "failed" then nil else ReactModule.createElement(View, {
		LayoutOrder = 1,
		tag = "size-full-0 auto-y",
		padding = {
			left = UDim.new(0, UseTokensResult.Padding.XLarge - UseTokensResult.Padding.Medium),
			right = UDim.new(0, UseTokensResult.Padding.XLarge - UseTokensResult.Padding.Medium)
		}
	}, {
		Bar = ReactModule.createElement(HeaderBar.Root, { hasBackground = false, spatialLayer = SpatialLayer.Base }, {
			Leading = ReactModule.createElement(HeaderBar.Leading, nil, {
				Row = ReactModule.createElement(View, { tag = "row align-y-center gap-small auto-xy" }, {
					Back = ReactModule.createElement(IconButton, {
						LayoutOrder = 1,
						testId = "moments-reframe-back",
						icon = BuilderIconsModule.Icon.ChevronLargeLeft,
						size = InputSize.Medium,
						variant = ButtonVariant.Utility,
						onActivated = p1.onBack
					}),
					Title = ReactModule.createElement(Text, {
						LayoutOrder = 2,
						tag = "auto-xy text-heading-small content-emphasis",
						Text = Strings.title
					})
				})
			}),
			Trailing = if p1.status == "ready" then ReactModule.createElement(HeaderBar.Trailing, nil, {
				Save = ReactModule.createElement(Button, {
					testId = "moments-reframe-save",
					text = Strings.save,
					variant = ButtonVariant.Utility,
					size = InputSize.Medium,
					onActivated = p1.onSave
				})
			}) else nil
		})
	})
	local Segments = {}
	
	for _, crop in p1.crops do
		table.insert(Segments, { id = crop.id, text = crop.label })
	end
	local Element1 = ReactModule.createElement(View, {
		LayoutOrder = 1,
		tag = "col gap-small size-full-0 auto-y"
	}, {
		Heading = ReactModule.createElement(SectionHeading, { layoutOrder = 1, text = Strings.cropHeading }),
		Control = ReactModule.createElement(View, { LayoutOrder = 2, tag = "size-full-0 auto-y" }, {
			Segments = ReactModule.createElement(SegmentedControl, {
				isCircular = true,
				testId = "moments-reframe-crop",
				segments = Segments,
				value = p1.selectedCrop,
				onActivated = function(p2)
					-- upvalues: p1 (copy)
					p1.onCropSelected((tostring(p2)))
				end,
				size = InputSize.Medium,
				variant = SegmentedControlVariant.Stroke,
				fillBehavior = FillBehavior.Fill
			})
		})
	})
	local Elements = {}
	
	for LayoutOrder, mode in p1.modes do
		Elements["Mode_" .. mode.id] = ReactModule.createElement(OptionSelectorGroup.Item, {
			LayoutOrder = LayoutOrder,
			value = mode.id,
			label = mode.label,
			icon = mode.icon,
			isDisabled = mode.isDisabled,
			testId = "moments-reframe-mode-" .. mode.id
		})
	end
	local Element2 = ReactModule.createElement(View, {
		LayoutOrder = 2,
		tag = "col gap-small size-full-0 auto-y"
	}, {
		Heading = ReactModule.createElement(SectionHeading, { layoutOrder = 1, text = Strings.cameraHeading }),
		["Modes_" .. UseStateResult] = ReactModule.createElement(OptionSelectorGroup.Root, {
			LayoutOrder = 2,
			testId = "moments-reframe-modes",
			value = p1.selectedMode,
			onValueChanged = UseResult,
			orientation = Orientation.Vertical,
			size = OptionSelectorGroupSize.XSmall
		}, Elements)
	})
	local Element3 = if p1.showAdjustments then ReactModule.createElement(View, {
		LayoutOrder = 3,
		tag = "col gap-small size-full-0 auto-y"
	}, {
		Heading = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = "row flex-x-between align-y-center gap-small size-full-0 auto-y"
		}, {
			Title = ReactModule.createElement(SectionHeading, { layoutOrder = 1, text = Strings.adjustHeading }),
			Reset = if p1.showReset then ReactModule.createElement(Button, {
				LayoutOrder = 2,
				testId = "moments-reframe-reset",
				text = Strings.reset,
				icon = BuilderIconsModule.Icon.ArrowSpinCounterClockwise,
				variant = ButtonVariant.Utility,
				size = InputSize.XSmall,
				onActivated = p1.onReset
			}) else nil
		}),
		Distance = if p1.showDistance then ReactModule.createElement(View, {
			LayoutOrder = 2,
			tag = "col gap-xxsmall size-full-0 auto-y"
		}, {
			Label = ReactModule.createElement(Text, {
				LayoutOrder = 1,
				tag = "auto-xy text-title-small content-default",
				Text = Strings.distance
			}),
			Row = ReactModule.createElement(View, {
				LayoutOrder = 2,
				tag = "row align-y-center gap-small size-full-0 auto-y"
			}, {
				Close = ReactModule.createElement(Text, {
					LayoutOrder = 1,
					tag = "auto-xy text-caption-small content-default",
					Text = Strings.distanceClose
				}),
				SliderSlot = ReactModule.createElement(View, { LayoutOrder = 2, tag = "grow auto-y" }, {
					Slider = ReactModule.createElement(Slider, {
						step = 0.01,
						testId = "moments-reframe-distance",
						value = p1.distance,
						range = _NumberRange,
						knobVisibility = Visibility.Always,
						onValueChanged = p1.onDistanceChanged
					})
				}),
				Far = ReactModule.createElement(Text, {
					LayoutOrder = 3,
					tag = "auto-xy text-caption-small content-default",
					Text = Strings.distanceFar
				})
			})
		}) else nil,
		Reverse = if p1.showReverse then ReactModule.createElement(Toggle, {
			LayoutOrder = 3,
			testId = "moments-reframe-reverse",
			label = Strings.reverseDirection,
			isChecked = p1.isReversed,
			onActivated = p1.onReverseChanged,
			size = InputSize.Small,
			placement = InputPlacement.End
		}) else nil
	}) else nil
	local t = {}
	
	if p1.status == "loading" then
		t.Loading = ReactModule.createElement(View, {
			LayoutOrder = 1,
			testId = "moments-reframe-loading",
			Size = UDim2.new(1, 0, 0, 96)
		}, {
			Skeleton = ReactModule.createElement(Skeleton, { radius = Radius.Medium })
		})
	elseif p1.status == "ready" then
		t.Sections = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = "col gap-xxlarge size-full-0 auto-y"
		}, { Crop = Element1, Camera = Element2, Adjust = Element3 })
	end
	return ReactModule.createElement(View, {
		tag = "col size-full bg-surface-100",
		testId = "moments-reframe-panel",
		LayoutOrder = p1.layoutOrder
	}, {
		Header = Element,
		Scroll = ReactModule.createElement(ScrollView, {
			LayoutOrder = 2,
			tag = "size-full",
			flexItem = { FlexMode = Enum.UIFlexMode.Shrink },
			layout = { FillDirection = Enum.FillDirection.Vertical },
			scroll = {
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				CanvasSize = UDim2.fromScale(0, 0),
				ScrollingDirection = Enum.ScrollingDirection.Y
			}
		}, {
			Content = ReactModule.createElement(View, {
				tag = "col size-full-0 auto-y",
				padding = {
					top = UDim.new(0, UseTokensResult.Padding.XSmall),
					bottom = UDim.new(0, UseTokensResult.Padding.XLarge),
					left = UDim.new(0, UseTokensResult.Padding.XLarge),
					right = UDim.new(0, UseTokensResult.Padding.XLarge)
				}
			}, t)
		})
	})
end