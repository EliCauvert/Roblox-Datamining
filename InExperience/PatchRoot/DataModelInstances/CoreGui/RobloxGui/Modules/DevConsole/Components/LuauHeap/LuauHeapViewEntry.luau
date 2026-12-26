-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 11.9ms ]]

local CorePackages = game:GetService("CorePackages")
local RoactModule = require(CorePackages.Packages.Roact)
local FoundationModule = require(CorePackages.Packages.Foundation)
local Components = script.Parent.Parent.Parent.Components
local CellLabelModule = require(Components.CellLabel)
local BannerButtonModule = require(Components.BannerButton)
local TooltipModule = require(Components.Tooltip)
local _ = require(script.Parent.LuauHeapTypes)
local FoundationHeapRowModule = require(script.Parent.FoundationHeapRow)
local FormatHeapComparisonValueModule = require(script.Parent.formatHeapComparisonValue)
local FFlagLuauHeapProfilerFoundationUIModule = require(script.Parent.FFlagLuauHeapProfilerFoundationUI)
local ConstantsModule = require(script.Parent.Parent.Parent.Constants)
local LineWidth = ConstantsModule.GeneralFormatting.LineWidth
local LineColor = ConstantsModule.GeneralFormatting.LineColor
local GraphEntryFrameHeight = ConstantsModule.LuauHeapFormatting.GraphEntryFrameHeight
local DepthIndent = ConstantsModule.LuauHeapFormatting.DepthIndent
local ValueCellWidth = ConstantsModule.LuauHeapFormatting.ValueCellWidth
local CellPadding = ConstantsModule.LuauHeapFormatting.CellPadding
local ValuePadding = ConstantsModule.LuauHeapFormatting.ValuePadding
local LuauHeapViewEntry = RoactModule.PureComponent:extend("LuauHeapViewEntry")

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

function LuauHeapViewEntry.init(p1)
	-- upvalues: FFlagLuauHeapProfilerFoundationUIModule (copy)
	p1.state = {
		expandedEllipsis = false,
		showTooltip = false,
		expanded = p1.props.depth == 0,
		tooltipPos = UDim2.fromOffset(0, 0)
	}
	
	if FFlagLuauHeapProfilerFoundationUIModule then
		p1.state.nameSize = Vector2.zero
		p1.state.nameTruncated = false
		
		function p1.updateNameFits()
			-- upvalues: p1 (copy)
			local NameLabel = p1.nameLabel
			
			if not NameLabel or p1.state.nameSize.X <= 0 or math.abs(NameLabel.AbsoluteSize.X - p1.state.nameSize.X) > 1 then return end
			local NoTextFits = not NameLabel.TextFits
			
			if NoTextFits ~= p1.state.nameTruncated then
				p1:setState({ nameTruncated = NoTextFits })
			end
		end
		
		function p1.onNameSizeChanged(Frame: Frame)
			-- upvalues: p1 (copy)
			if Frame.AbsoluteSize ~= p1.state.nameSize then
				p1:setState({ nameSize = Frame.AbsoluteSize })
			end
		end
		
		function p1.onNameRefChanged(NameLabel)
			-- upvalues: p1 (copy)
			if p1.nameFitsConnection then
				p1.nameFitsConnection:Disconnect()
				p1.nameFitsConnection = nil
			end
			p1.nameLabel = NameLabel
			
			if NameLabel then
				p1.nameFitsConnection = NameLabel.Changed:Connect(function(p2)
					-- upvalues: p1 (upval)
					if p2 == "TextFits" or p2 == "AbsoluteSize" or p2 == "TextBounds" then
						p1.updateNameFits()
					end
				end)
				p1.updateNameFits()
			end
		end
	end
	function p1.onButtonPress()
		-- upvalues: p1 (copy)
		p1:setState(function(p2)
			return { expanded = not p2.expanded }
		end)
	end
	
	function p1.onExpandEllipsis()
		-- upvalues: p1 (copy)
		p1:setState({ expandedEllipsis = true })
	end
	
	function p1:onMouseEnter(XOffset, YOffset)
		-- upvalues: p1 (copy)
		p1:setState({
			showTooltip = true,
			tooltipPos = UDim2.fromOffset(XOffset, YOffset)
		})
	end
	
	function p1:onMouseMove(XOffset, YOffset)
		-- upvalues: p1 (copy)
		p1:setState({
			showTooltip = true,
			tooltipPos = UDim2.fromOffset(XOffset, YOffset)
		})
	end
	
	function p1.onMouseLeave()
		-- upvalues: p1 (copy)
		p1:setState({ showTooltip = false })
	end
end

function LuauHeapViewEntry.willUnmount(p1)
	if p1.nameFitsConnection then
		p1.nameFitsConnection:Disconnect()
	end
end

function LuauHeapViewEntry.didUpdate(p1)
	-- upvalues: FFlagLuauHeapProfilerFoundationUIModule (copy)
	if FFlagLuauHeapProfilerFoundationUIModule then
		p1.updateNameFits()
	end
end

function LuauHeapViewEntry.renderChildren(p1, Children, Children1)
	-- upvalues: RoactModule (copy), LuauHeapViewEntry (copy)
	if not p1.state.expanded then
		return {}
	end
	if #Children == 0 and (Children1 == nil or #Children1 == 0) then
		return {}
	end
	local Elements = {}
	local TotalSize = p1.props.data.TotalSize
	local NewDepth = p1.props.depth + 1
	local NewTotalSize = 0
	local NewTotalSize1 = 0
	local Index = 0
	
	local function getCompareInfo(p2)
		-- upvalues: Children1 (copy)
		if Children1 then
			for _, Value in ipairs(Children1) do
				if p2.Name == Value.Name then
					return Value
				end
			end
		end
		return nil
	end
	local Flag = nil
	local Compare = nil
	
	for _, Child in ipairs(Children) do
		if Children1 then
			Flag = false
			
			for _, Value in ipairs(Children1) do
				if Child.Name == Value.Name then
					Compare = Value
					Flag = true
					break
				end
			end
			if not Flag then
				Compare = nil
			end
		else
			Compare = nil
		end
		if Child.TotalSize <= 128 and #Children > 4 and not p1.state.expandedEllipsis then
			NewTotalSize += Child.TotalSize
			
			if Compare then
				NewTotalSize1 += Compare.TotalSize
			end
		else
			Index += 1
			Elements[Index] = RoactModule.createElement(LuauHeapViewEntry, {
				tokens = p1.props.tokens,
				layoutOrder = TotalSize - Child.TotalSize,
				depth = NewDepth,
				data = Child,
				compare = Compare
			})
		end
	end
	if NewTotalSize > 0 then
		Index += 1
		Elements[Index] = RoactModule.createElement(LuauHeapViewEntry, {
			tokens = p1.props.tokens,
			layoutOrder = TotalSize,
			depth = NewDepth,
			data = {
				Name = "...",
				Size = NewTotalSize,
				TotalSize = NewTotalSize,
				Children = {}
			},
			compare = if Children1 then {
				Name = "...",
				Size = NewTotalSize1,
				TotalSize = NewTotalSize1,
				Children = {}
			} else nil,
			customButtonPress = p1.onExpandEllipsis
		})
	end
	if Children1 then
		local Flag1 = nil
		for _, Compare1 in ipairs(Children1) do
			Flag1 = false
			
			for _, Child in ipairs(Children) do
				if Child.Name == Compare1.Name then
					Flag1 = true
					break
				end
			end
			if not Flag1 then
				Index += 1
				Elements[Index] = RoactModule.createElement(LuauHeapViewEntry, {
					tokens = p1.props.tokens,
					layoutOrder = TotalSize,
					depth = NewDepth,
					data = {
						Size = 0,
						TotalSize = 0,
						Name = Compare1.Name,
						Source = Compare1.Source,
						Children = {}
					},
					compare = Compare1
				})
			end
		end
	end
	return Elements
end

function LuauHeapViewEntry:renderValues(List)
	-- upvalues: ValueCellWidth (copy), ValuePadding (copy), GraphEntryFrameHeight (copy), RoactModule (copy), BorderedCellLabel (copy)
	local Elements = {}
	local _UDim2 = UDim2.new(ValueCellWidth, -ValuePadding, 0, GraphEntryFrameHeight)
	local _UDim2_1 = UDim2.new(1 - ValueCellWidth * #List, ValuePadding, 0, 0)
	
	for i, Value in ipairs(List) do
		Elements[tostring(i)] = RoactModule.createElement(BorderedCellLabel, {
			text = tostring(Value),
			size = _UDim2,
			pos = _UDim2_1 + UDim2.fromScale(ValueCellWidth * (i - 1), 0)
		})
	end
	return Elements
end

function LuauHeapViewEntry.render(p3)
	-- upvalues: FFlagLuauHeapProfilerFoundationUIModule (copy), RoactModule (copy), FoundationModule (copy), FoundationHeapRowModule (copy), FormatHeapComparisonValueModule (copy), GraphEntryFrameHeight (copy), DepthIndent (copy), ValueCellWidth (copy), CellPadding (copy), TooltipModule (copy), BannerButtonModule (copy), CellLabelModule (copy)
	if FFlagLuauHeapProfilerFoundationUIModule then
		local Props = p3.props
		local Data = Props.data
		local Compare = Props.compare
		local Tokens = Props.tokens
		local Name = if Data.Name and Data.Name ~= "" then Data.Name elseif Props.depth == 0 then "<root>" else "<anonymous>"
		local Source = if Data.Source and Data.Source ~= "" then Data.Source else Name
		local IsExpandable: boolean = #Data.Children > 0 or (if Compare == nil then Props.customButtonPress ~= nil else #Compare.Children > 0 or Props.customButtonPress ~= nil)
		
		return RoactModule.createElement(FoundationModule.View, {
			tag = "col size-full-0 auto-y",
			Size = Props.size,
			LayoutOrder = Props.layoutOrder
		}, {
			Row = RoactModule.createElement(FoundationHeapRowModule, {
				reserveChevron = true,
				layoutOrder = -1,
				tokens = Tokens,
				name = Name,
				values = {
					FormatHeapComparisonValueModule(Data.TotalSize, if Compare then Compare.TotalSize else nil, Tokens),
					FormatHeapComparisonValueModule(Data.Size, if Compare then Compare.Size else nil, Tokens)
				},
				depth = Props.depth,
				isExpandable = IsExpandable,
				isExpanded = p3.state.expanded,
				onActivated = if IsExpandable then Props.customButtonPress or p3.onButtonPress else nil,
				tooltipText = if Source == Name and not p3.state.nameTruncated then nil else Source,
				nameSize = p3.state.nameSize,
				onNameSizeChanged = p3.onNameSizeChanged,
				nameRef = p3.onNameRefChanged
			}),
			Children = RoactModule.createFragment(p3:renderChildren(Data.Children, if Compare then Compare.Children else nil))
		})
	else
		local Props = p3.props
		local Size = Props.size or UDim2.new(1, 0, 0, GraphEntryFrameHeight)
		local Depth = Props.depth
		local LayoutOrder = Props.layoutOrder or 0
		local ScaledDepth = Depth * DepthIndent
		local Data = Props.data
		local Compare = Props.compare
		local List = {
			if Compare and Compare.TotalSize ~= Data.TotalSize then string.format("%d <font color=\"#%s\">(%s%d)</font>", Data.TotalSize, if Data.TotalSize < Compare.TotalSize then "0f0" else "f00", if Data.TotalSize < Compare.TotalSize then "" else "+", Data.TotalSize - Compare.TotalSize) else string.format("%.0f", Data.TotalSize),
			if Compare and Compare.Size ~= Data.Size then string.format("%d <font color=\"#%s\">(%s%d)</font>", Data.Size, if Data.Size < Compare.Size then "0f0" else "f00", if Data.Size < Compare.Size then "" else "+", Data.Size - Compare.Size) else string.format("%.0f", Data.Size)
		}
		local Root: string = if Depth == 0 then "<root>" else "<anonymous>"
		local Name = if Data.Name and #Data.Name ~= 0 then Data.Name else Root
		local Source = if Data.Source and #Data.Source ~= 0 then Data.Source else Name
		
		return RoactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = Size,
			LayoutOrder = LayoutOrder,
			AutomaticSize = Enum.AutomaticSize.Y
		}, {
			tooltip = if p3.state.showTooltip then RoactModule.createElement(TooltipModule, { text = Source, pos = p3.state.tooltipPos }) else nil,
			layout = RoactModule.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Vertical,
				HorizontalAlignment = Enum.HorizontalAlignment.Right,
				SortOrder = Enum.SortOrder.LayoutOrder
			}),
			button = RoactModule.createElement(BannerButtonModule, {
				layoutOrder = -1,
				size = UDim2.new(1, 0, 0, GraphEntryFrameHeight),
				inset = ScaledDepth,
				isExpanded = p3.state.expanded,
				isExpandable = #Data.Children ~= 0 or (if Compare == nil then Props.customButtonPress ~= nil else #Compare.Children ~= 0 or Props.customButtonPress ~= nil),
				onButtonPress = if Props.customButtonPress then Props.customButtonPress else p3.onButtonPress,
				onMouseEnter = p3.onMouseEnter,
				onMouseLeave = p3.onMouseLeave,
				onMouseMove = p3.onMouseMove
			}, {
				name = RoactModule.createElement(CellLabelModule, {
					textWrapped = false,
					text = Name,
					size = UDim2.new(UDim.new(1 - ValueCellWidth * #List, -(CellPadding + ScaledDepth)), UDim.new(1, 0)),
					pos = UDim2.new(0, CellPadding + ScaledDepth, 0, 0),
					textTruncate = Enum.TextTruncate.SplitWord
				}),
				values = RoactModule.createFragment(p3:renderValues(List))
			}),
			children = RoactModule.createFragment(p3:renderChildren(Data.Children, if Compare then Compare.Children else nil))
		})
	end
end

return LuauHeapViewEntry