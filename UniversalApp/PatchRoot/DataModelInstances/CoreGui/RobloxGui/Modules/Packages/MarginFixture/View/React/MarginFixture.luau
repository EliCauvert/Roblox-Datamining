local Parent = script:FindFirstAncestor("MarginFixture").Parent
local FoundationModule = require(Parent.Foundation)
local FocusTargetLabelsModule = require(Parent.MarginFixture.focusTargetLabels)
local HeadingModule = require(Parent.MarginFixture.heading)
local MarkerHeightModule = require(Parent.MarginFixture.markerHeight)
local MarkerWidthModule = require(Parent.MarginFixture.markerWidth)
local ParagraphModule = require(Parent.MarginFixture.paragraph)
local PopoverActionModule = require(Parent.MarginFixture.popoverAction)
local PopoverTriggerModule = require(Parent.MarginFixture.popoverTrigger)
local TextAreaLabelModule = require(Parent.MarginFixture.textAreaLabel)
local TextAreaPlaceholderModule = require(Parent.MarginFixture.textAreaPlaceholder)
local TextInputLabelModule = require(Parent.MarginFixture.textInputLabel)
local TextInputPlaceholderModule = require(Parent.MarginFixture.textInputPlaceholder)
local TileCountModule = require(Parent.MarginFixture.tileCount)
local TooltipTitleModule = require(Parent.MarginFixture.tooltipTitle)
local ReactResult = require(Parent.OverflowMenu.Components.OverflowMenu).react()
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactResult1 = require(Parent.TetheredPopover.Components.TetheredPopover).react()
local FlexItem = { FlexMode = Enum.UIFlexMode.Fill }
local Shortcut = { Enum.KeyCode.LeftControl, Enum.KeyCode.Comma }

local function TextField(Frame: Frame)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy), TextAreaLabelModule (copy), TextAreaPlaceholderModule (copy), TextInputLabelModule (copy), TextInputPlaceholderModule (copy)
	local UseBindingResult, UseBindingResult2 = TypedReactModule.useBinding("")
	
	return if Frame.multiLine then TypedReactModule.createElement(FoundationModule.TextArea, {
		text = UseBindingResult,
		onChanged = UseBindingResult2,
		label = TextAreaLabelModule,
		placeholder = TextAreaPlaceholderModule,
		width = UDim.new(1, 0),
		LayoutOrder = Frame.LayoutOrder
	}) else TypedReactModule.createElement(FoundationModule.TextInput, {
		text = UseBindingResult,
		onChanged = UseBindingResult2,
		label = TextInputLabelModule,
		placeholder = TextInputPlaceholderModule,
		width = UDim.new(1, 0),
		LayoutOrder = Frame.LayoutOrder
	})
end

local function InlineMenu(Frame)
	-- upvalues: TypedReactModule (copy), ReactResult (copy)
	return TypedReactModule.createElement(ReactResult, {
		viewModel = Frame.viewModel,
		LayoutOrder = Frame.LayoutOrder
	})
end

local function InlinePopover(Frame)
	-- upvalues: TypedReactModule (copy), ReactResult1 (copy), FoundationModule (copy), PopoverTriggerModule (copy), PopoverActionModule (copy)
	return TypedReactModule.createElement(ReactResult1, {
		viewModel = Frame.viewModel,
		renderAnchor = function(OnActivated)
			-- upvalues: TypedReactModule (upval), FoundationModule (upval), PopoverTriggerModule (upval), Frame (copy)
			return TypedReactModule.createElement(FoundationModule.Button, {
				testId = "--margin-fixture-popover-trigger",
				text = PopoverTriggerModule,
				onActivated = OnActivated,
				LayoutOrder = Frame.LayoutOrder
			})
		end
	}, {
		Action = TypedReactModule.createElement(FoundationModule.Button, {
			text = PopoverActionModule,
			onActivated = function() end
		})
	})
end

local function EdgeMarkers(Frame)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy), MarkerWidthModule (copy), MarkerHeightModule (copy), FlexItem (copy)
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "row size-full-0 auto-y",
		LayoutOrder = Frame.LayoutOrder
	}, {
		Left = TypedReactModule.createElement(FoundationModule.View, {
			tag = "bg-emphasis",
			LayoutOrder = 1,
			Size = UDim2.fromOffset(MarkerWidthModule, MarkerHeightModule)
		}),
		Filler = TypedReactModule.createElement(FoundationModule.View, { tag = "size-0-0", LayoutOrder = 2, flexItem = FlexItem }),
		Right = TypedReactModule.createElement(FoundationModule.View, {
			tag = "bg-emphasis",
			LayoutOrder = 3,
			Size = UDim2.fromOffset(MarkerWidthModule, MarkerHeightModule)
		})
	})
end

return TypedReactModule.memo(function(p1)
	-- upvalues: TileCountModule (copy), TypedReactModule (copy), FoundationModule (copy), FlexItem (copy), FocusTargetLabelsModule (copy), EdgeMarkers (copy), HeadingModule (copy), ParagraphModule (copy), TextField (copy), InlineMenu (copy), InlinePopover (copy), TooltipTitleModule (copy), Shortcut (copy)
	local Elements = {}
	
	for i = 1, TileCountModule do
		Elements[`Tile{i}`] = TypedReactModule.createElement(FoundationModule.View, {
			tag = "auto-y bg-surface-100 radius-medium padding-medium",
			flexItem = FlexItem,
			LayoutOrder = i
		}, {
			Label = TypedReactModule.createElement(FoundationModule.Text, {
				tag = "size-full-0 auto-y text-body-medium content-default",
				Text = `Tile {i}`
			})
		})
	end
	local Elements1 = {}
	
	for LayoutOrder, Text in FocusTargetLabelsModule do
		Elements1[`FocusTarget{LayoutOrder}`] = TypedReactModule.createElement(FoundationModule.Button, {
			text = Text,
			LayoutOrder = LayoutOrder,
			onActivated = function() end
		})
	end
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y col gap-medium bg-shift-400 data-testid=MarginFixtureFrame",
		LayoutOrder = p1.layoutOrder
	}, {
		TopMarkers = TypedReactModule.createElement(EdgeMarkers, { LayoutOrder = 1 }),
		Heading = TypedReactModule.createElement(FoundationModule.Text, {
			tag = "size-full-0 auto-y text-heading-small content-emphasis",
			LayoutOrder = 3,
			Text = HeadingModule
		}),
		Paragraph = TypedReactModule.createElement(FoundationModule.Text, {
			tag = "size-full-0 auto-y text-body-medium content-default",
			TextWrapped = true,
			LayoutOrder = 4,
			Text = ParagraphModule,
			TextXAlignment = Enum.TextXAlignment.Left
		}),
		Tiles = TypedReactModule.createElement(FoundationModule.View, {
			tag = "row size-full-0 auto-y gap-medium",
			LayoutOrder = 5
		}, Elements),
		FocusTargets = if p1.focusTargets == false then nil else TypedReactModule.createElement(FoundationModule.View, {
			tag = "row wrap size-full-0 auto-y gap-medium",
			LayoutOrder = 6
		}, Elements1),
		TextInput = if p1.focusTargets == false then nil else TypedReactModule.createElement(TextField, { LayoutOrder = 7, multiLine = false }),
		TextArea = if p1.focusTargets == false or p1.textArea ~= true then nil else TypedReactModule.createElement(TextField, { LayoutOrder = 8, multiLine = true }),
		InlineControls = if p1.focusTargets == false then nil else TypedReactModule.createElement(FoundationModule.View, {
			tag = "row size-full-0 auto-y gap-medium",
			LayoutOrder = 2
		}, {
			Menu = if p1.menu == nil then nil else TypedReactModule.createElement(InlineMenu, { LayoutOrder = 1, viewModel = p1.menu }),
			Popover = if p1.popover == nil then nil else TypedReactModule.createElement(InlinePopover, { LayoutOrder = 2, viewModel = p1.popover }),
			Tooltip = TypedReactModule.createElement(FoundationModule.Tooltip, {
				LayoutOrder = 3,
				title = TooltipTitleModule,
				shortcut = Shortcut
			}, TypedReactModule.createElement(FoundationModule.IconButton, {
				icon = FoundationModule.Enums.IconName.Gear,
				onActivated = function() end
			}))
		}),
		BottomMarkers = TypedReactModule.createElement(EdgeMarkers, { LayoutOrder = 9 })
	})
end)