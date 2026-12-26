-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local CorePackages = game:GetService("CorePackages")
local RoactModule = require(CorePackages.Packages.Roact)
local FoundationModule = require(CorePackages.Packages.Foundation)
local Components = script.Parent.Parent.Parent.Components
local CellLabelModule = require(Components.CellLabel)
local BannerButtonModule = require(Components.BannerButton)
local _ = require(script.Parent.LuauHeapTypes)
local FoundationHeapRowModule = require(script.Parent.FoundationHeapRow)
local FFlagLuauHeapProfilerFoundationUIModule = require(script.Parent.FFlagLuauHeapProfilerFoundationUI)
local ConstantsModule = require(script.Parent.Parent.Parent.Constants)
local LineWidth = ConstantsModule.GeneralFormatting.LineWidth
local LineColor = ConstantsModule.GeneralFormatting.LineColor
local RefEntryFrameHeight = ConstantsModule.LuauHeapFormatting.RefEntryFrameHeight
local _ = ConstantsModule.LuauHeapFormatting.DepthIndent
local ValueCellWidth = ConstantsModule.LuauHeapFormatting.ValueCellWidth
local CellPadding = ConstantsModule.LuauHeapFormatting.CellPadding
local ValuePadding = ConstantsModule.LuauHeapFormatting.ValuePadding
local LuauHeapViewPathEntryModule = require(script.Parent.LuauHeapViewPathEntry)
local LuauHeapViewRefEntry = RoactModule.PureComponent:extend("LuauHeapViewRefEntry")

local function BorderedCellLabel(p1)
	-- upvalues: RoactModule (copy), CellLabelModule (copy), LineWidth (copy), ValuePadding (copy), LineColor (copy)
	return RoactModule.createFragment({
		Label = RoactModule.createElement(CellLabelModule, {
			richText = true,
			text = p1.text,
			size = p1.size,
			pos = p1.pos
		}),
		LeftBorder = RoactModule.createElement("Frame", {
			BorderSizePixel = 0,
			Size = UDim2.new(UDim.new(0, LineWidth), p1.size.Y),
			Position = UDim2.fromOffset(-ValuePadding, 0) + p1.pos,
			AnchorPoint = Vector2.new(0, 0),
			BackgroundColor3 = LineColor
		})
	})
end

function LuauHeapViewRefEntry.init(p1)
	p1.state = { expanded = false }
	
	function p1.onButtonPress()
		-- upvalues: p1 (copy)
		p1:setState(function(p2)
			return { expanded = not p2.expanded }
		end)
	end
end

function LuauHeapViewRefEntry:renderValues(List)
	-- upvalues: ValueCellWidth (copy), ValuePadding (copy), RefEntryFrameHeight (copy), RoactModule (copy), BorderedCellLabel (copy)
	local Elements = {}
	local _UDim2 = UDim2.new(ValueCellWidth, -ValuePadding, 0, RefEntryFrameHeight)
	local _UDim2_1 = UDim2.new(1 - ValueCellWidth * #List, ValuePadding, 0, 0)
	
	for i, Value in List do
		Elements[tostring(i)] = RoactModule.createElement(BorderedCellLabel, {
			text = tostring(Value),
			size = _UDim2,
			pos = _UDim2_1 + UDim2.fromScale(ValueCellWidth * (i - 1), 0)
		})
	end
	return Elements
end

function LuauHeapViewRefEntry.renderChildren(p1, Paths)
	-- upvalues: RoactModule (copy), LuauHeapViewPathEntryModule (copy)
	local Elements = {}
	
	if p1.state.expanded and Paths and #Paths then
		for LayoutOrder, Path in ipairs(Paths) do
			Elements[LayoutOrder] = RoactModule.createElement(LuauHeapViewPathEntryModule, {
				depth = 1,
				tokens = p1.props.tokens,
				layoutOrder = LayoutOrder,
				name = `Path #{LayoutOrder}`,
				data = Path
			})
		end
	end
	return Elements
end

function LuauHeapViewRefEntry.render(p2)
	-- upvalues: FFlagLuauHeapProfilerFoundationUIModule (copy), RoactModule (copy), FoundationModule (copy), FoundationHeapRowModule (copy), RefEntryFrameHeight (copy), ValueCellWidth (copy), BannerButtonModule (copy), CellLabelModule (copy), CellPadding (copy)
	if FFlagLuauHeapProfilerFoundationUIModule then
		local Data = p2.props.data
		local IsExpandable: boolean = Data.Paths ~= nil and #Data.Paths > 0
		
		return RoactModule.createElement(FoundationModule.View, {
			tag = "col size-full-0 auto-y",
			Size = p2.props.size,
			LayoutOrder = p2.props.layoutOrder
		}, {
			Row = RoactModule.createElement(FoundationHeapRowModule, {
				reserveChevron = true,
				layoutOrder = -1,
				tokens = p2.props.tokens,
				name = Data.Name,
				values = { `{Data.Count}`, `{Data.Instances}` },
				isExpandable = IsExpandable,
				isExpanded = p2.state.expanded,
				onActivated = if IsExpandable then p2.onButtonPress else nil
			}),
			Children = RoactModule.createFragment(p2:renderChildren(Data.Paths))
		})
	else
		local Props = p2.props
		local Size = Props.size or UDim2.new(1, 0, 0, RefEntryFrameHeight)
		local LayoutOrder = Props.layoutOrder or 0
		local Data = Props.data
		local List = { `{Data.Count}`, `{Data.Instances}` }
		
		return RoactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = Size,
			LayoutOrder = LayoutOrder,
			AutomaticSize = Enum.AutomaticSize.Y
		}, {
			layout = RoactModule.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Vertical,
				HorizontalAlignment = Enum.HorizontalAlignment.Right,
				SortOrder = Enum.SortOrder.LayoutOrder
			}),
			button = RoactModule.createElement(BannerButtonModule, {
				inset = 0,
				layoutOrder = -1,
				size = UDim2.new(1, 0, 0, RefEntryFrameHeight),
				isExpanded = p2.state.expanded,
				isExpandable = Data.Paths and #Data.Paths ~= 0,
				onButtonPress = p2.onButtonPress
			}, {
				name = RoactModule.createElement(CellLabelModule, {
					text = Data.Name,
					size = UDim2.new(UDim.new(1 - ValueCellWidth * #List, 0), UDim.new(1, 0)),
					pos = UDim2.new(0, CellPadding, 0, 0)
				}),
				values = RoactModule.createFragment(p2:renderValues(List))
			}),
			children = RoactModule.createFragment(p2:renderChildren(Data.Paths))
		})
	end
end

return LuauHeapViewRefEntry