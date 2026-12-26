-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local CorePackages = game:GetService("CorePackages")
local RoactModule = require(CorePackages.Packages.Roact)
local FoundationModule = require(CorePackages.Packages.Foundation)
local FoundationHeapRowModule = require(script.Parent.FoundationHeapRow)
local FFlagLuauHeapProfilerFoundationUIModule = require(script.Parent.FFlagLuauHeapProfilerFoundationUI)
local Components = script.Parent.Parent.Parent.Components
local CellLabelModule = require(Components.CellLabel)
local BannerButtonModule = require(Components.BannerButton)
local _ = require(script.Parent.LuauHeapTypes)
local ConstantsModule = require(script.Parent.Parent.Parent.Constants)
local _ = ConstantsModule.GeneralFormatting.LineWidth
local _ = ConstantsModule.GeneralFormatting.LineColor
local PathEntryFrameHeight = ConstantsModule.LuauHeapFormatting.PathEntryFrameHeight
local DepthIndent = ConstantsModule.LuauHeapFormatting.DepthIndent
local _ = ConstantsModule.LuauHeapFormatting.ValueCellWidth
local CellPadding = ConstantsModule.LuauHeapFormatting.CellPadding
local _ = ConstantsModule.LuauHeapFormatting.ValuePadding
local LuauHeapViewPathEntry = RoactModule.PureComponent:extend("LuauHeapViewPathEntry")

function LuauHeapViewPathEntry.init(p1)
	p1.state = { expanded = false }
	
	function p1.onButtonPress()
		-- upvalues: p1 (copy)
		p1:setState(function(p2)
			return { expanded = not p2.expanded }
		end)
	end
end

function LuauHeapViewPathEntry.renderChildren(p1, List)
	-- upvalues: FFlagLuauHeapProfilerFoundationUIModule (copy), RoactModule (copy), FoundationHeapRowModule (copy), DepthIndent (copy), CellPadding (copy), CellLabelModule (copy), PathEntryFrameHeight (copy)
	if FFlagLuauHeapProfilerFoundationUIModule then
		local Elements = {}
		
		if p1.state.expanded and List then
			for LayoutOrder, Name in List do
				Elements[LayoutOrder] = RoactModule.createElement(FoundationHeapRowModule, {
					reserveChevron = true,
					hasDivider = false,
					tokens = p1.props.tokens,
					name = Name,
					depth = p1.props.depth + 1,
					layoutOrder = LayoutOrder
				})
			end
		end
		return Elements
	else
		local Elements1 = {}
		local NewDepthIndent = 2 * DepthIndent + CellPadding
		
		if p1.state.expanded and List and #List then
			for LayoutOrder1, Text in ipairs(List) do
				Elements1[LayoutOrder1] = RoactModule.createElement(CellLabelModule, {
					text = Text,
					layoutOrder = LayoutOrder1,
					size = UDim2.new(UDim.new(1, -NewDepthIndent), UDim.new(0, PathEntryFrameHeight)),
					pos = UDim2.new(0, NewDepthIndent, 0, 0)
				})
			end
		end
		return Elements1
	end
end

function LuauHeapViewPathEntry.render(p2)
	-- upvalues: FFlagLuauHeapProfilerFoundationUIModule (copy), RoactModule (copy), FoundationModule (copy), FoundationHeapRowModule (copy), PathEntryFrameHeight (copy), DepthIndent (copy), BannerButtonModule (copy), CellLabelModule (copy), CellPadding (copy)
	if FFlagLuauHeapProfilerFoundationUIModule then
		local IsExpandable = #p2.props.data > 0
		
		return RoactModule.createElement(FoundationModule.View, {
			tag = "col size-full-0 auto-y",
			Size = p2.props.size,
			LayoutOrder = p2.props.layoutOrder
		}, {
			Row = RoactModule.createElement(FoundationHeapRowModule, {
				reserveChevron = true,
				layoutOrder = -1,
				tokens = p2.props.tokens,
				name = p2.props.name,
				depth = p2.props.depth,
				isExpandable = IsExpandable,
				isExpanded = p2.state.expanded,
				onActivated = if IsExpandable then p2.onButtonPress else nil
			}),
			Children = RoactModule.createFragment(p2:renderChildren(p2.props.data))
		})
	else
		local Props = p2.props
		local Data = Props.data
		local ScaledDepth = Props.depth * DepthIndent
		
		return RoactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = Props.size or UDim2.new(1, 0, 0, PathEntryFrameHeight),
			LayoutOrder = Props.layoutOrder or 0,
			AutomaticSize = Enum.AutomaticSize.Y
		}, {
			layout = RoactModule.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Vertical,
				HorizontalAlignment = Enum.HorizontalAlignment.Right,
				SortOrder = Enum.SortOrder.LayoutOrder
			}),
			button = RoactModule.createElement(BannerButtonModule, {
				layoutOrder = -1,
				size = UDim2.new(1, 0, 0, PathEntryFrameHeight),
				inset = ScaledDepth,
				isExpanded = p2.state.expanded,
				isExpandable = #Data ~= 0,
				onButtonPress = p2.onButtonPress
			}, {
				name = RoactModule.createElement(CellLabelModule, {
					text = Props.name,
					size = UDim2.new(UDim.new(1, -ScaledDepth), UDim.new(1, 0)),
					pos = UDim2.new(0, CellPadding + ScaledDepth, 0, 0)
				})
			}),
			children = RoactModule.createFragment(p2:renderChildren(Data))
		})
	end
end

return LuauHeapViewPathEntry