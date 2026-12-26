-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 17.8ms ]]

local CorePackages = game:GetService("CorePackages")
local RoactModule = require(CorePackages.Packages.Roact)
local _ = require(CorePackages.Packages.React)
local FoundationModule = require(CorePackages.Packages.Foundation)
local LuauHeapHelpContainerModule = require(script.Parent.LuauHeapHelp.LuauHeapHelpContainer)
local RoactRoduxModule = require(CorePackages.Packages.RoactRodux)
local Components = script.Parent.Parent.Parent.Components
local HeaderButtonModule = require(Components.HeaderButton)
local BannerButtonModule = require(Components.BannerButton)
local CellLabelModule = require(Components.CellLabel)
local BoxButtonModule = require(Components.BoxButton)
local LuauHeapViewEntryModule = require(script.Parent.LuauHeapViewEntry)
local LuauHeapViewStatEntryModule = require(script.Parent.LuauHeapViewStatEntry)
local LuauHeapViewRefEntryModule = require(script.Parent.LuauHeapViewRefEntry)
local _ = require(script.Parent.LuauHeapTypes)
local FoundationHeapCellModule = require(script.Parent.FoundationHeapCell)
local FFlagLuauHeapProfilerFoundationUIModule = require(script.Parent.FFlagLuauHeapProfilerFoundationUI)
local Actions = script.Parent.Parent.Parent.Actions
local SetLuauHeapActiveSnapshotModule = require(Actions.SetLuauHeapActiveSnapshot)
local SetLuauHeapCompareSnapshotModule = require(Actions.SetLuauHeapCompareSnapshot)
local ConstantsModule = require(script.Parent.Parent.Parent.Constants)
local LineWidth = ConstantsModule.GeneralFormatting.LineWidth
local LineColor = ConstantsModule.GeneralFormatting.LineColor
local HeaderFrameHeight = ConstantsModule.GeneralFormatting.HeaderFrameHeight
local EntryFrameHeight = ConstantsModule.GeneralFormatting.EntryFrameHeight
local ValueCellWidth = ConstantsModule.LuauHeapFormatting.ValueCellWidth
local CellPadding = ConstantsModule.LuauHeapFormatting.CellPadding
local ValuePadding = ConstantsModule.LuauHeapFormatting.ValuePadding
local SnapshotWidth = ConstantsModule.LuauHeapFormatting.SnapshotWidth
local SnapshotHighlightSize = ConstantsModule.LuauHeapFormatting.SnapshotHighlightSize
local TabsHeight = ConstantsModule.LuauHeapFormatting.TabsHeight
local TabButtonWidth = ConstantsModule.LuauHeapFormatting.TabButtonWidth
local TabButtonHeight = ConstantsModule.LuauHeapFormatting.TabButtonHeight
local _ = ConstantsModule.LuauHeapFormatting.TabButtonPad
local TabHighlightHeight = ConstantsModule.LuauHeapFormatting.TabHighlightHeight
local TableHintHeight = ConstantsModule.LuauHeapFormatting.TableHintHeight
local Map = {
	graph = {
		hint = "Graph displays the size of the objects in Luau VM aggregated by the shortest path from the root Engine references to them.\n\t\tMost important root references are ModuleScript tables and functions connected to signals or the task scheduler.",
		headers = { "Name", "Size", "Self" },
		initFragmentSource = function(p1)
			return p1:renderChildren()
		end
	},
	tag = {
		hint = "This memory breakdown displays how much memory is used by Luau VM types.",
		headers = { "Name", "Size", "Count" },
		initFragmentSource = function(p1)
			return p1:renderChildrenStats("TagBreakdown")
		end
	},
	memcat = {
		hint = "Memory separated by the category at the time of allocation.\n\t\tMemory category is assigned to the thread performing the allocation, not the script.\n\t\tDefault value is based on the script name. Custom value can be assigned using 'debug.setmemorycategory' API.",
		headers = { "Name", "Size", "Count" },
		initFragmentSource = function(p1)
			return p1:renderChildrenStats("MemcatBreakdown")
		end
	},
	userdata = {
		hint = "This breakdown shows how much memory inside Luau VM is taken by custom Roblox engine classes.\n\t\tFor DataModel classes like 'Part' this does not include the memory taken inside the engine itself.",
		headers = { "Name", "Size", "Count" },
		initFragmentSource = function(p1)
			return p1:renderChildrenStats("UserdataBreakdown")
		end
	},
	[if game:GetEngineFeature("UnparentedInstances") then "UniqueRefs" else "refs"] = {
		hint = "This view shows engine DataModel instances that are only referenced by Luau VM and are not directly parented to the DataModel.\n\t\tFor each instance, it will show the set of paths that make it accessible and prevent garbage collection.\n\t\tMost often, engine Luau references come from ModuleScript tables, active signal connections and active coroutines in the task scheduler.",
		headers = { "Name", "Count", "Total Instances" },
		initFragmentSource = function(p1)
			return p1:renderChildrenRefs()
		end
	}
}

if game:GetEngineFeature("UnparentedInstances") then
	Map.UnparentedRefs = {
		hint = "This view shows engine DataModel instances that are not parented to any instance (and are also not unique references).\n\t\tFor each instance, it will show the set of paths that make it accessible and prevent garbage collection.\n\t\t",
		headers = { "Name", "Count", "Total Instances" },
		initFragmentSource = function(p1)
			return p1:renderUnparentedRefs()
		end
	}
end
local LuauHeapView = RoactModule.PureComponent:extend("LuauHeapView")

local function getEmptyStateText(p1, p2, ActiveTab, Text: string)
	if not p1 then
		return "No snapshots yet. Create a snapshot to view heap details."
	end
	local v1 = false
	
	if ActiveTab == "graph" then
		local Enabled: boolean = #p1.Graph.Children > 0 or p2 ~= nil and #p2.Graph.Children > 0
		v1 = not Text or Text == "" or string.find(string.lower(p1.Graph.Name), string.lower(Text), 1, true) or Enabled
	elseif ActiveTab == "tag" then
		v1 = #p1.TagBreakdown > 0
	elseif ActiveTab == "memcat" then
		v1 = #p1.MemcatBreakdown > 0
	elseif ActiveTab == "userdata" then
		v1 = #p1.UserdataBreakdown > 0
	elseif p1.Refs then
		local UnparentedReferences = if ActiveTab == "UnparentedRefs" then p1.Refs.UnparentedReferences else p1.Refs.Roots
		v1 = UnparentedReferences ~= nil and #UnparentedReferences > 0
	end
	return if v1 then nil elseif Text and Text ~= "" then "No search results in this tab. Try another search or clear the search." else "No entries in this snapshot for this tab."
end

function LuauHeapView.renderSnapshotList(p1)
	-- upvalues: RoactModule (copy), BannerButtonModule (copy), EntryFrameHeight (copy), CellLabelModule (copy), CellPadding (copy), SnapshotHighlightSize (copy), LineColor (copy), BoxButtonModule (copy)
	local Elements = {}
	
	for ActiveSnapshot, _ in p1.props.data do
		Elements[ActiveSnapshot] = RoactModule.createElement(BannerButtonModule, {
			inset = 0,
			isExpanded = false,
			isExpandable = false,
			size = UDim2.new(1, 0, 0, EntryFrameHeight),
			layoutOrder = ActiveSnapshot,
			onButtonPress = function()
				-- upvalues: p1 (copy), ActiveSnapshot (copy)
				p1.props.dispatchSetLuauHeapActiveSnapshot(ActiveSnapshot)
			end
		}, {
			name = RoactModule.createElement(CellLabelModule, {
				text = `Snapshot #{ActiveSnapshot}`,
				size = UDim2.new(UDim.new(1, 0), UDim.new(1, 0)),
				pos = UDim2.new(0, CellPadding, 0, 0)
			}),
			HorizontalHighlightTop = if p1.props.activeSnapshot == ActiveSnapshot then RoactModule.createElement("Frame", {
				Size = UDim2.new(1, 0, 0, SnapshotHighlightSize),
				BackgroundColor3 = LineColor
			}) else nil,
			HorizontalHighlightBottom = if p1.props.activeSnapshot == ActiveSnapshot then RoactModule.createElement("Frame", {
				Size = UDim2.new(1, 0, 0, SnapshotHighlightSize),
				Position = UDim2.new(0, 0, 1, -SnapshotHighlightSize),
				BackgroundColor3 = LineColor
			}) else nil,
			HorizontalHighlightLeft = if p1.props.activeSnapshot == ActiveSnapshot then RoactModule.createElement("Frame", {
				Size = UDim2.new(0, SnapshotHighlightSize, 1, 0),
				BackgroundColor3 = LineColor
			}) else nil,
			HorizontalHighlightRight = if p1.props.activeSnapshot == ActiveSnapshot then RoactModule.createElement("Frame", {
				Size = UDim2.new(0, SnapshotHighlightSize, 1, 0),
				Position = UDim2.new(1, -SnapshotHighlightSize, 0, 0),
				BackgroundColor3 = LineColor
			}) else nil,
			Compare = if p1.props.activeSnapshot == ActiveSnapshot then nil else RoactModule.createElement(BoxButtonModule, {
				text = "Compare",
				size = UDim2.new(0.3, -6, 1, -6),
				pos = UDim2.new(0.7, 3, 0, 3),
				onClicked = function()
					-- upvalues: p1 (copy), ActiveSnapshot (copy)
					p1.props.dispatchSetLuauHeapCompareSnapshot(ActiveSnapshot)
				end
			})
		})
	end
	return Elements
end

function LuauHeapView.renderChildren(p2)
	-- upvalues: RoactModule (copy), LuauHeapViewEntryModule (copy)
	local Entry = p2.props.data[p2.props.activeSnapshot]
	local Entry1 = p2.props.data[p2.props.compareSnapshot]
	
	return RoactModule.createElement(LuauHeapViewEntryModule, {
		layoutOrder = 0,
		depth = 0,
		tokens = p2.props.tokens,
		data = if Entry then Entry.Graph else nil,
		compare = if Entry1 then Entry1.Graph else nil
	})
end

function LuauHeapView.renderChildrenStats(p2, p3)
	-- upvalues: RoactModule (copy), LuauHeapViewStatEntryModule (copy)
	local Entry = p2.props.data[p2.props.compareSnapshot]
	local Entry1 = if Entry then Entry[p3] else nil
	local Elements = {}
	local Compare = nil
	
	for i, Data in p2.props.data[p2.props.activeSnapshot][p3] do
		Compare = nil
		
		if Entry1 then
			for _, Value in ipairs(Entry1) do
				if Data.Name == Value.Name then
					Compare = Value
					break
				end
			end
		end
		Elements[i] = RoactModule.createElement(LuauHeapViewStatEntryModule, {
			depth = 0,
			tokens = p2.props.tokens,
			layoutOrder = -Data.Size,
			data = Data,
			compare = Compare
		})
	end
	return Elements
end

function LuauHeapView.renderUnparentedRefs(p4)
	-- upvalues: RoactModule (copy), LuauHeapViewRefEntryModule (copy)
	local Refs = p4.props.data[p4.props.activeSnapshot].Refs
	
	if not Refs then
		return {}
	end
	local UnparentedReferences = Refs.UnparentedReferences
	
	if not UnparentedReferences then
		return {}
	end
	local Elements = {}
	
	for i, UnparentedReference in UnparentedReferences do
		Elements[i] = RoactModule.createElement(LuauHeapViewRefEntryModule, {
			depth = 0,
			tokens = p4.props.tokens,
			layoutOrder = -UnparentedReference.Instances,
			data = UnparentedReference
		})
	end
	return Elements
end

function LuauHeapView.renderChildrenRefs(p5)
	-- upvalues: RoactModule (copy), LuauHeapViewRefEntryModule (copy)
	local Refs = p5.props.data[p5.props.activeSnapshot].Refs
	
	if not Refs then
		return {}
	end
	assert(Refs)
	local Roots = Refs.Roots
	local Elements = {}
	
	for i, Root in Roots do
		Elements[i] = RoactModule.createElement(LuauHeapViewRefEntryModule, {
			depth = 0,
			tokens = p5.props.tokens,
			layoutOrder = -Root.Instances,
			data = Root
		})
	end
	return Elements
end

function LuauHeapView.createTabSelector(p6, Size, Position)
	-- upvalues: RoactModule (copy), BoxButtonModule (copy), TabButtonWidth (copy), TabButtonHeight (copy), TabHighlightHeight (copy), ConstantsModule (copy)
	local function onTabSelected(ActiveTab) --[[ Line: 321 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: p6 (copy)
		p6:setState({ activeTab = ActiveTab })
	end
	
	local function createButton(ActiveTab, Text, A)
		-- upvalues: RoactModule (upval), BoxButtonModule (upval), TabButtonWidth (upval), TabButtonHeight (upval), p6 (copy), onTabSelected (copy)
		return RoactModule.createElement(BoxButtonModule, {
			text = Text,
			size = UDim2.new(0, TabButtonWidth, 0, TabButtonHeight),
			pos = UDim2.new(0, TabButtonWidth * A, 0, 0),
			onClicked = function()
				-- upvalues: ActiveTab (copy), p6 (upval), onTabSelected (upval)
				onTabSelected(ActiveTab)
			end
		})
	end
	
	local function createHighlight(ActiveTab, Scale)
		-- upvalues: p6 (copy), RoactModule (upval), TabButtonWidth (upval), TabHighlightHeight (upval), TabButtonHeight (upval), ConstantsModule (upval)
		return if p6.state.activeTab == ActiveTab then RoactModule.createElement("Frame", {
			BorderSizePixel = 0,
			ZIndex = 10,
			Size = UDim2.new(0, TabButtonWidth, 0, TabHighlightHeight),
			Position = UDim2.new(0, TabButtonWidth * Scale, 0, TabButtonHeight - TabHighlightHeight),
			BackgroundColor3 = ConstantsModule.Color.HighlightBlue
		}) else nil
	end
	
	if game:GetEngineFeature("UnparentedInstances") then
		return RoactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = Size,
			Position = Position
		}, {
			Graph = createButton("graph", "Graph", 0),
			GraphHighlight = createHighlight("graph", 0),
			Tags = createButton("tag", "Object Tags", 1),
			TagHighlight = createHighlight("tag", 1),
			Memcat = createButton("memcat", "Memory Categories", 2),
			MemcatHighlight = createHighlight("memcat", 2),
			Userdata = createButton("userdata", "Object Classes", 3),
			UserdataHighlight = createHighlight("userdata", 3),
			Refs = createButton("UniqueRefs", "Unique References", 4),
			RefHighlight = createHighlight("UniqueRefs", 4),
			UnparentedInstances = createButton("UnparentedRefs", "Unparented Instances", 5),
			UnparentedHighlight = createHighlight("UnparentedRefs", 5)
		})
	else
		return RoactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = Size,
			Position = Position
		}, {
			Graph = createButton("graph", "Graph", 0),
			GraphHighlight = createHighlight("graph", 0),
			Tags = createButton("tag", "Object Tags", 1),
			TagHighlight = createHighlight("tag", 1),
			Memcat = createButton("memcat", "Memory Categories", 2),
			MemcatHighlight = createHighlight("memcat", 2),
			Userdata = createButton("userdata", "Object Classes", 3),
			UserdataHighlight = createHighlight("userdata", 3),
			Refs = createButton("refs", "Unique References", 4),
			RefHighlight = createHighlight("refs", 4),
			UnparentedInstances = createButton("UnparentedRefs", "Unparented Instances", 5),
			UnparentedHighlight = createHighlight("UnparentedRefs", 5)
		})
	end
end

function LuauHeapView.createStatsTableHeader(p6, YScale, YOffset, Entry)
	-- upvalues: RoactModule (copy), SnapshotWidth (copy), HeaderFrameHeight (copy), HeaderButtonModule (copy), ValueCellWidth (copy), ValuePadding (copy), CellPadding (copy), LineColor (copy), LineWidth (copy)
	return RoactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1 - SnapshotWidth, 0, 0, HeaderFrameHeight),
		Position = UDim2.new(SnapshotWidth, 0, YScale, YOffset)
	}, {
		First = if Entry[1] then RoactModule.createElement(HeaderButtonModule, {
			text = Entry[1],
			size = UDim2.new(1 - ValueCellWidth * 2, -ValuePadding - CellPadding, 0, HeaderFrameHeight),
			pos = UDim2.new(0, CellPadding, 0, 0),
			sortfunction = p6.onSortChanged
		}) else nil,
		Second = if Entry[2] then RoactModule.createElement(HeaderButtonModule, {
			text = Entry[2],
			size = UDim2.new(ValueCellWidth, -CellPadding, 0, HeaderFrameHeight),
			pos = UDim2.new(1 - ValueCellWidth * 2, ValuePadding, 0, 0),
			sortfunction = p6.onSortChanged
		}) else nil,
		Third = if Entry[3] then RoactModule.createElement(HeaderButtonModule, {
			text = Entry[3],
			size = UDim2.new(ValueCellWidth, -CellPadding, 0, HeaderFrameHeight),
			pos = UDim2.new(1 - ValueCellWidth, ValuePadding, 0, 0),
			sortfunction = p6.onSortChanged
		}) else nil,
		TopHorizontal = RoactModule.createElement("Frame", {
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 0, 1),
			BackgroundColor3 = LineColor
		}),
		LowerHorizontal = RoactModule.createElement("Frame", {
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 0, LineWidth),
			Position = UDim2.new(0, 0, 1, 0),
			BackgroundColor3 = LineColor
		}),
		Vertical1 = RoactModule.createElement("Frame", {
			BorderSizePixel = 0,
			Size = UDim2.new(0, LineWidth, 1, 0),
			Position = UDim2.new(1 - ValueCellWidth, 0, 0, 0),
			BackgroundColor3 = LineColor
		}),
		Vertical2 = RoactModule.createElement("Frame", {
			BorderSizePixel = 0,
			Size = UDim2.new(0, LineWidth, 1, 0),
			Position = UDim2.new(1 - ValueCellWidth * 2, 0, 0, 0),
			BackgroundColor3 = LineColor
		})
	})
end

function LuauHeapView.init(p6)
	-- upvalues: FFlagLuauHeapProfilerFoundationUIModule (copy)
	p6.state = { activeTab = "graph" }
	
	if FFlagLuauHeapProfilerFoundationUIModule then
		p6.state.viewportSize = Vector2.zero
		
		function p6.onViewportSizeChanged(Frame)
			-- upvalues: p6 (copy)
			p6:setState({ viewportSize = Frame.AbsoluteSize })
		end
		
		p6.state.detailsSize = Vector2.zero
		p6.state.tabRowHeight = 0
		
		function p6.onTabRowSizeChanged(Frame)
			-- upvalues: p6 (copy)
			p6:setState({ tabRowHeight = Frame.AbsoluteSize.Y })
		end
		
		function p6.onDetailsSizeChanged(Frame)
			-- upvalues: p6 (copy)
			p6:setState({ detailsSize = Frame.AbsoluteSize })
		end
		
		function p6.onTabActivated(ActiveTab)
			-- upvalues: p6 (copy)
			p6:setState({ activeTab = ActiveTab })
		end
		
		function p6.onExitComparison()
			-- upvalues: p6 (copy)
			p6.props.dispatchSetLuauHeapCompareSnapshot(0)
		end
	end
end

function LuauHeapView.renderFoundationSnapshotList(p6)
	-- upvalues: RoactModule (copy), FoundationModule (copy)
	local Elements = {}
	
	for Entry in p6.props.data do
		local IsActiveSnapshotMatch = p6.props.activeSnapshot == Entry
		local IsCompareSnapshotMatch = p6.props.compareSnapshot == Entry
		Elements[tostring(Entry)] = RoactModule.createElement(FoundationModule.View, {
			tag = "col gap-xsmall size-full-0 auto-y padding-small radius-small",
			backgroundStyle = if IsActiveSnapshotMatch then p6.props.tokens.Color.Surface.Surface_300 else nil,
			LayoutOrder = Entry,
			testId = `--luau-heap-snapshot-{Entry}`
		}, {
			Select = RoactModule.createElement(FoundationModule.Button, {
				LayoutOrder = 1,
				text = `Snapshot #{Entry}`,
				variant = if IsActiveSnapshotMatch then FoundationModule.Enums.ButtonVariant.SoftEmphasis else FoundationModule.Enums.ButtonVariant.Utility,
				size = FoundationModule.Enums.InputSize.XSmall,
				width = UDim.new(1, 0),
				onActivated = function()
					-- upvalues: p6 (copy), Entry (copy)
					p6.props.dispatchSetLuauHeapActiveSnapshot(Entry)
				end,
				testId = `--luau-heap-select-{Entry}`
			}),
			Role = if IsActiveSnapshotMatch then RoactModule.createElement(FoundationModule.Text, {
				Text = "Active",
				tag = "size-full-0 auto-y text-caption-small text-align-x-center content-emphasis",
				LayoutOrder = 2
			}) else nil,
			Compare = if IsCompareSnapshotMatch or not IsActiveSnapshotMatch then RoactModule.createElement(FoundationModule.Button, {
				LayoutOrder = 3,
				text = if IsCompareSnapshotMatch then "Baseline - Exit" else "Compare",
				variant = if IsCompareSnapshotMatch then FoundationModule.Enums.ButtonVariant.Standard else FoundationModule.Enums.ButtonVariant.Utility,
				size = FoundationModule.Enums.InputSize.XSmall,
				width = UDim.new(1, 0),
				onActivated = if IsCompareSnapshotMatch then p6.onExitComparison else function()
					-- upvalues: p6 (copy), Entry (copy)
					p6.props.dispatchSetLuauHeapCompareSnapshot(Entry)
				end,
				testId = if IsCompareSnapshotMatch then "--luau-heap-exit-comparison" else `--luau-heap-compare-{Entry}`
			}) else nil
		})
	end
	return Elements
end

function LuauHeapView.render(p7)
	-- upvalues: FFlagLuauHeapProfilerFoundationUIModule (copy), Map (copy), getEmptyStateText (copy), RoactModule (copy), FoundationHeapCellModule (copy), FoundationModule (copy), SnapshotWidth (copy), LuauHeapHelpContainerModule (copy), ConstantsModule (copy), HeaderButtonModule (copy), CellPadding (copy), HeaderFrameHeight (copy), TabsHeight (copy), TableHintHeight (copy)
	if FFlagLuauHeapProfilerFoundationUIModule then
		local Tokens = p7.props.tokens
		local Entry = Map[p7.state.activeTab]
		local EmptyStateText = getEmptyStateText(p7.props.data[p7.props.activeSnapshot], p7.props.data[p7.props.compareSnapshot], p7.state.activeTab, p7.props.searchTerm)
		local Tabs = {
			{ id = "graph", text = "Graph" },
			{ id = "tag", text = "Object Tags" },
			{ id = "memcat", text = "Memory Categories" },
			{ id = "userdata", text = "Object Classes" },
			{
				text = "Unique References",
				id = if game:GetEngineFeature("UnparentedInstances") then "UniqueRefs" else "refs"
			}
		}
		
		if game:GetEngineFeature("UnparentedInstances") then
			table.insert(Tabs, { id = "UnparentedRefs", text = "Unparented Instances" })
		end
		local Title = "Heap view"
		
		for _, Tab in Tabs do
			if Tab.id == p7.state.activeTab then
				Title = Tab.text
				break
			end
		end
		local Scroll = {
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			CanvasSize = UDim2.fromOffset(0, 0),
			ScrollingDirection = Enum.ScrollingDirection.Y,
			VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar
		}
		local Layout = {
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder
		}
		local Elements = {}
		
		for Column, Header in Entry.headers do
			Elements[tostring(Column)] = RoactModule.createElement(FoundationHeapCellModule, {
				isHeader = true,
				text = Header,
				column = Column,
				columnCount = #Entry.headers
			})
		end
		return RoactModule.createElement(FoundationModule.View, {
			tag = "row fill gap-small clip",
			testId = "--luau-heap-content",
			Size = p7.props.size,
			LayoutOrder = p7.props.layoutOrder,
			onAbsoluteSizeChanged = p7.onViewportSizeChanged
		}, {
			Sidebar = RoactModule.createElement(FoundationModule.View, {
				tag = "col gap-small padding-small radius-small bg-surface-200",
				LayoutOrder = 1,
				testId = "--luau-heap-sidebar",
				Size = UDim2.fromScale(SnapshotWidth, 1),
				sizeConstraint = {
					MinSize = Vector2.new(Tokens.Size.Size_2400 + Tokens.Size.Size_1600, 0),
					MaxSize = Vector2.new(Tokens.Size.Size_2400 * 3, math.huge)
				}
			}, {
				Title = RoactModule.createElement(FoundationModule.Text, {
					Text = "Snapshots",
					tag = "size-full-0 auto-y text-label-small content-default",
					LayoutOrder = 1
				}),
				Create = RoactModule.createElement(FoundationModule.Button, {
					text = "Create Snapshot",
					LayoutOrder = 2,
					testId = "--luau-heap-capture",
					isLoading = p7.props.captureTarget ~= nil,
					onActivated = p7.props.onCreateSnapshot,
					variant = FoundationModule.Enums.ButtonVariant.Emphasis,
					size = FoundationModule.Enums.InputSize.XSmall,
					width = UDim.new(1, 0)
				}),
				Error = if p7.props.captureError then RoactModule.createElement(FoundationModule.ScrollView, {
					LayoutOrder = 3,
					testId = "--luau-heap-capture-error",
					Size = UDim2.new(1, 0, 0, (math.min(Tokens.Size.Size_1600, p7.state.viewportSize.Y * 0.2))),
					scroll = Scroll
				}, {
					Text = RoactModule.createElement(FoundationModule.Text, {
						tag = "size-full-0 auto-y text-caption-small text-wrap text-align-y-top content-alert",
						Text = p7.props.captureError
					})
				}) else nil,
				Snapshots = RoactModule.createElement(FoundationModule.ScrollView, {
					tag = "fill size-full-0",
					LayoutOrder = 4,
					testId = "--luau-heap-snapshots",
					scroll = Scroll,
					layout = Layout
				}, p7:renderFoundationSnapshotList()),
				Clear = RoactModule.createElement(FoundationModule.Button, {
					text = "Clear Snapshots",
					LayoutOrder = 5,
					testId = "--luau-heap-clear",
					onActivated = p7.props.onClearSnapshots,
					isDisabled = #p7.props.data == 0,
					variant = FoundationModule.Enums.ButtonVariant.Standard,
					size = FoundationModule.Enums.InputSize.XSmall,
					width = UDim.new(1, 0)
				})
			}),
			Details = RoactModule.createElement(FoundationModule.View, {
				tag = "col fill gap-small size-0-full clip",
				LayoutOrder = 2,
				testId = "--luau-heap-details",
				onAbsoluteSizeChanged = p7.onDetailsSizeChanged
			}, {
				TabRow = RoactModule.createElement(FoundationModule.View, {
					tag = "row align-y-center gap-small size-full-0 auto-y",
					LayoutOrder = 1,
					testId = "--luau-heap-tab-row",
					onAbsoluteSizeChanged = p7.onTabRowSizeChanged
				}, {
					TabsContainer = RoactModule.createElement(FoundationModule.View, { tag = "fill size-0-0 auto-y", LayoutOrder = 1 }, {
						Tabs = RoactModule.createElement(FoundationModule.Tabs, {
							LayoutOrder = 1,
							testId = "--luau-heap-tabs",
							tabs = Tabs,
							activeTabId = p7.state.activeTab,
							onActivated = p7.onTabActivated,
							size = FoundationModule.Enums.InputSize.XSmall,
							fillBehavior = FoundationModule.Enums.FillBehavior.Fit
						})
					}),
					HelpContainer = RoactModule.createElement(FoundationModule.View, { tag = "auto-xy", LayoutOrder = 2 }, {
						Help = RoactModule.createElement(LuauHeapHelpContainerModule, {
							key = p7.state.activeTab,
							title = Title,
							text = Entry.hint,
							viewportSize = Vector2.new(p7.state.detailsSize.X, (math.max(0, p7.state.detailsSize.Y - p7.state.tabRowHeight - Tokens.Gap.Small)))
						})
					})
				}),
				Headers = RoactModule.createElement(FoundationModule.View, {
					tag = "row size-full-600 bg-surface-200",
					LayoutOrder = 3,
					testId = "--luau-heap-headers"
				}, Elements),
				Entries = RoactModule.createElement(FoundationModule.ScrollView, {
					tag = "fill size-full-0",
					LayoutOrder = 4,
					testId = "--luau-heap-entries",
					scroll = Scroll,
					layout = Layout
				}, if EmptyStateText then {
					Empty = RoactModule.createElement(FoundationModule.Text, {
						tag = "size-full-0 auto-y padding-small text-body-small text-wrap text-align-x-center content-muted",
						Text = EmptyStateText
					})
				} else Entry.initFragmentSource(p7))
			})
		})
	else
		local LayoutOrder = p7.props.layoutOrder
		local Size = p7.props.size
		local TextLabel = nil
		local Entry1 = Map[p7.state.activeTab]
		
		if not p7.props.data or #p7.props.data == 0 then
			TextLabel = RoactModule.createElement("TextLabel", {
				Text = "Capture a Snapshot to view details",
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 1, 0),
				Position = UDim2.new(0, 0, 0, 0),
				TextColor3 = ConstantsModule.Color.Text,
				LayoutOrder = LayoutOrder
			})
		end
		return RoactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = Size,
			LayoutOrder = LayoutOrder
		}, {
			SnapshotHeader = RoactModule.createElement(HeaderButtonModule, {
				text = "Snapshots",
				size = UDim2.new(SnapshotWidth, -CellPadding, 0, HeaderFrameHeight),
				pos = UDim2.new(0, CellPadding, 0, 0)
			}),
			Snapshots = RoactModule.createElement("ScrollingFrame", {
				BackgroundTransparency = 1,
				ScrollBarThickness = 5,
				Size = UDim2.new(SnapshotWidth, -4, 1, -HeaderFrameHeight),
				Position = UDim2.new(0, 2, 0, HeaderFrameHeight),
				VerticalScrollBarInset = Enum.ScrollBarInset.None,
				CanvasSize = UDim2.fromScale(0, 0),
				AutomaticCanvasSize = Enum.AutomaticSize.Y
			}, {
				Layout = RoactModule.createElement("UIListLayout", {
					FillDirection = Enum.FillDirection.Vertical,
					SortOrder = Enum.SortOrder.LayoutOrder
				}),
				Stroke = RoactModule.createElement("UIStroke", { Thickness = 2, Color = Color3.new(0.6, 0.6, 0.6) }),
				Children = RoactModule.createFragment(p7:renderSnapshotList())
			}),
			Tabs = p7:createTabSelector(UDim2.new(1 - SnapshotWidth, 0, 0, TabsHeight), UDim2.new(SnapshotWidth, 0, 0, 0)),
			Hint = RoactModule.createElement("TextLabel", {
				BackgroundTransparency = 1,
				Size = UDim2.new(1 - SnapshotWidth, 0, 0, TableHintHeight),
				Position = UDim2.new(SnapshotWidth, 0, 0, TabsHeight),
				Text = Entry1.hint,
				TextColor3 = ConstantsModule.Color.Text
			}),
			Headers = p7:createStatsTableHeader(0, TabsHeight + TableHintHeight, Entry1.headers),
			Entries = RoactModule.createElement("ScrollingFrame", {
				BackgroundTransparency = 1,
				ScrollBarThickness = 5,
				Size = UDim2.new(1 - SnapshotWidth, 0, 1, -(TabsHeight + TableHintHeight + HeaderFrameHeight)),
				Position = UDim2.new(SnapshotWidth, 0, 0, TabsHeight + TableHintHeight + HeaderFrameHeight),
				VerticalScrollBarInset = Enum.ScrollBarInset.None,
				CanvasSize = UDim2.fromScale(0, 0),
				AutomaticCanvasSize = Enum.AutomaticSize.Y
			}, {
				Layout = RoactModule.createElement("UIListLayout", {
					FillDirection = Enum.FillDirection.Vertical,
					SortOrder = Enum.SortOrder.LayoutOrder
				}),
				Children = if TextLabel then TextLabel else RoactModule.createFragment(Entry1.initFragmentSource(p7))
			})
		})
	end
end

return RoactRoduxModule.UNSTABLE_connect2(nil, function(Callback)
	-- upvalues: SetLuauHeapActiveSnapshotModule (copy), SetLuauHeapCompareSnapshotModule (copy)
	return {
		dispatchSetLuauHeapActiveSnapshot = function(p8)
			-- upvalues: Callback (copy), SetLuauHeapActiveSnapshotModule (upval)
			Callback(SetLuauHeapActiveSnapshotModule(p8))
		end,
		dispatchSetLuauHeapCompareSnapshot = function(p8)
			-- upvalues: Callback (copy), SetLuauHeapCompareSnapshotModule (upval)
			Callback(SetLuauHeapCompareSnapshotModule(p8))
		end
	}
end)(LuauHeapView)