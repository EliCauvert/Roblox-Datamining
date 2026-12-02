local CorePackages = game:GetService("CorePackages")
local _ = game:GetService("ScriptContext")
local HttpService = game:GetService("HttpService")
local HeapProfilerService = game:GetService("HeapProfilerService")
local Players = game:GetService("Players")
local RoactModule = require(CorePackages.Packages.Roact)
local ReactModule = require(CorePackages.Packages.React)
local RoactRoduxModule = require(CorePackages.Packages.RoactRodux)
local MemoizeFunction = require(CorePackages.Workspace.Packages.AppCommonLib).memoize
local Components = script.Parent.Parent.Parent.Components
local DataConsumerModule = require(Components.DataConsumer)
local UtilAndTabModule = require(Components.UtilAndTab)
local BoxButtonModule = require(Components.BoxButton)
local LuauHeapViewModule = require(script.Parent.LuauHeapView)
local _ = require(script.Parent.LuauHeapTypes)
local GetLuauHeapSnapshotModule = require(script.Parent.getLuauHeapSnapshot)
local FoundationModule = require(CorePackages.Packages.Foundation)
local ReactFocusNavigationModule = require(CorePackages.Packages.ReactFocusNavigation)
local FocusNavigationUtilsModule = require(CorePackages.Workspace.Packages.FocusNavigationUtils)
local FFlagLuauHeapProfilerFoundationUIModule = require(script.Parent.FFlagLuauHeapProfilerFoundationUI)
local Actions = script.Parent.Parent.Parent.Actions
local SetLuauHeapStateModule = require(Actions.SetLuauHeapState)
local SetLuauHeapProfileTargetModule = require(Actions.SetLuauHeapProfileTarget)
local ConstantsModule = require(script.Parent.Parent.Parent.Constants)
local MainRowPadding = ConstantsModule.GeneralFormatting.MainRowPadding
local MainViewLuauHeap = RoactModule.PureComponent:extend("MainViewLuauHeap")
local _ = game:GetService("CoreGui"):WaitForChild("RobloxGui")

local function filterNode(Tbl, Text: string)
	-- upvalues: filterNode (copy)
	if Text == nil then
		return false
	end
	local Copy = table.clone(Tbl)
	local HasFoundAt = Copy.Name ~= nil and string.find(string.lower(Copy.Name), string.lower(Text), 1, true) ~= nil
	
	if Copy.Source ~= nil then
		local HasFoundAt1 = string.find(string.lower(Copy.Source), string.lower(Text), 1, true) ~= nil
		HasFoundAt = HasFoundAt or HasFoundAt1
	end
	if Copy.Paths ~= nil then
		for _, path in Copy.Paths do
			for _, value in path do
				local HasFoundAt2 = string.find(string.lower(value), string.lower(Text), 1, true) ~= nil
				HasFoundAt = HasFoundAt or HasFoundAt2
			end
		end
	end
	if Copy.Roots ~= nil then
		local Roots = {}
		
		for _, root in Copy.Roots do
			local Copy1 = table.clone(root)
			local FilterNodeResult = filterNode(Copy1, Text)
			
			if FilterNodeResult then
				table.insert(Roots, Copy1)
			end
			HasFoundAt = HasFoundAt or FilterNodeResult
		end
		Copy.Roots = Roots
	end
	if Copy.Children ~= nil then
		local Children = {}
		
		for _, child in Copy.Children do
			local FilterNodeResult = filterNode(table.clone(child), Text)
			
			if FilterNodeResult then
				table.insert(Children, child)
			end
			HasFoundAt = HasFoundAt or FilterNodeResult
		end
		Copy.Children = Children
	end
	return if HasFoundAt then Copy else nil
end

local function filterHeapReportsStatEntryList(MemcatBreakdown, Text: string)
	if Text == nil then
		return MemcatBreakdown
	end
	local List = {}
	
	for _, value in MemcatBreakdown do
		if string.find(string.lower(value.Name), string.lower(Text), 1, true) ~= nil then
			table.insert(List, (table.clone(value)))
		end
	end
	return List
end

local function filterHeapReportGraph(Tbl, Text: string, p1: number)
	-- upvalues: filterHeapReportGraph (copy)
	if Text == nil then
		return Tbl
	end
	local Copy = table.clone(Tbl)
	local Children = {}
	
	for _, child in Copy.Children do
		local FilterHeapReportGraphResult = filterHeapReportGraph(child, Text, p1 + 1)
		
		if FilterHeapReportGraphResult then
			table.insert(Children, FilterHeapReportGraphResult)
		end
	end
	Copy.Children = Children
	
	if p1 == 0 then
		return Copy
	else
		local HasFoundAt: boolean = string.find(string.lower(Copy.Name), string.lower(Text), 1, true) ~= nil or #Children > 0
		
		return if HasFoundAt then Copy else nil
	end
end

local function filterUniqueRefEntryPath(List, Text: string)
	if Text == nil then
		return List
	end
	local List1 = {}
	
	for _, value in List do
		if string.find(string.lower(value), string.lower(Text), 1, true) ~= nil then
			table.insert(List1, value)
		end
	end
	return if #List1 > 0 then List1 else nil
end

local function filterUniqueRefEntryPathList(Paths, p2)
	-- upvalues: filterUniqueRefEntryPath (copy)
	if p2 == nil then
		return Paths
	end
	local List = {}
	
	for _, path in Paths do
		local FilterUniqueRefEntryPathResult = filterUniqueRefEntryPath(path, p2)
		
		if FilterUniqueRefEntryPathResult then
			table.insert(List, FilterUniqueRefEntryPathResult)
		end
	end
	return List
end

local function filterUniqueRefEntry(Tbl, Text: string)
	-- upvalues: FFlagLuauHeapProfilerFoundationUIModule (copy), filterUniqueRefEntryPathList (copy)
	if Text == nil then
		return Tbl
	end
	if FFlagLuauHeapProfilerFoundationUIModule then
		local Lowered = string.lower(Text)
		
		if string.find(string.lower(Tbl.Name), Lowered, 1, true) ~= nil then
			return Tbl
		end
		local Paths = {}
		
		for _, path in Tbl.Paths do
			for _, value in path do
				if string.find(string.lower(value), Lowered, 1, true) ~= nil then
					table.insert(Paths, path)
					break
				end
			end
		end
		if #Paths == 0 then
			return nil
		else
			local Copy1 = table.clone(Tbl)
			Copy1.Paths = Paths
			
			return Copy1
		end
	else
		local Copy = table.clone(Tbl)
		local HasFoundAt = string.find(string.lower(Copy.Name), string.lower(Text), 1, true) ~= nil
		local FilterUniqueRefEntryPathListResult = filterUniqueRefEntryPathList(Copy.Paths, Text)
		Copy.Paths = FilterUniqueRefEntryPathListResult
		
		if #FilterUniqueRefEntryPathListResult > 0 then
			HasFoundAt = true
		end
		return if HasFoundAt then Copy else nil
	end
end

local function filterUniqueRefReport(Tbl, p3)
	-- upvalues: filterUniqueRefEntry (copy), FFlagLuauHeapProfilerFoundationUIModule (copy)
	if p3 == nil or Tbl == nil then
		return Tbl
	end
	local Copy = table.clone(Tbl)
	local Roots = {}
	
	for _, root in Copy.Roots do
		local FilterUniqueRefEntryResult = filterUniqueRefEntry(root, p3)
		
		if FilterUniqueRefEntryResult then
			table.insert(Roots, FilterUniqueRefEntryResult)
		end
	end
	Copy.Roots = Roots
	
	if FFlagLuauHeapProfilerFoundationUIModule and Copy.UnparentedReferences then
		local UnparentedReferences = {}
		
		for _, unparentedReference in Copy.UnparentedReferences do
			local FilterUniqueRefEntryResult = filterUniqueRefEntry(unparentedReference, p3)
			
			if FilterUniqueRefEntryResult then
				table.insert(UnparentedReferences, FilterUniqueRefEntryResult)
			end
		end
		Copy.UnparentedReferences = UnparentedReferences
	end
	return Copy
end

local function filterSnapshots(List, p4, _)
	-- upvalues: filterHeapReportsStatEntryList (copy), filterHeapReportGraph (copy), filterUniqueRefReport (copy)
	if p4 == nil then
		return List
	end
	local List1 = {}
	
	for _, value in List do
		local Copy = table.clone(value)
		Copy.TagBreakdown = filterHeapReportsStatEntryList(Copy.TagBreakdown, p4)
		Copy.MemcatBreakdown = filterHeapReportsStatEntryList(Copy.MemcatBreakdown, p4)
		Copy.UserdataBreakdown = filterHeapReportsStatEntryList(Copy.UserdataBreakdown, p4)
		Copy.Graph = filterHeapReportGraph(Copy.Graph, p4, 0)
		
		if Copy.Refs then
			Copy.Refs = filterUniqueRefReport(Copy.Refs, p4)
		end
		table.insert(List1, Copy)
	end
	return List1
end

function MainViewLuauHeap.getState(p5, p6)
	return if p6 then p5.props.client else p5.props.server
end

function MainViewLuauHeap.getActiveState(p5)
	return p5.props.isClientView, p5:getState(p5.props.isClientView)
end

function MainViewLuauHeap.captureSnapshot(p5)
	-- upvalues: GetLuauHeapSnapshotModule (copy)
	local IsClientView = p5.props.isClientView
	local Client: string = if IsClientView then "Client" else "Server"
	local ClientCapture: string = if IsClientView then "clientCapture" else "serverCapture"
	
	if not p5.captureRequests[Client] then
		local CaptureRequest = {}
		p5.captureRequests[Client] = CaptureRequest
		p5:setState({ [ClientCapture] = { isLoading = true } })
		task.defer(function()
			-- upvalues: p5 (copy), Client (copy), CaptureRequest (copy), GetLuauHeapSnapshotModule (upval), IsClientView (copy), ClientCapture (copy)
			if p5.captureRequests[Client] ~= CaptureRequest then return end
			local Success, Result = pcall(GetLuauHeapSnapshotModule, IsClientView)
			
			if p5.captureRequests[Client] ~= CaptureRequest then return end
			p5.captureRequests[Client] = nil
			
			if Success then
				local Copy = table.clone(p5:getState(IsClientView))
				Copy.snapshots = table.clone(Copy.snapshots)
				table.insert(Copy.snapshots, Result)
				Copy.active = #Copy.snapshots
				p5.dispatchSetLuauHeapState(IsClientView, Copy)
				p5:setState({ [ClientCapture] = { isLoading = false } })
				
				return
			else
				p5:setState({
					[ClientCapture] = {
						isLoading = false,
						error = `Could not capture the {Client} snapshot: {tostring(Result)}. Try again.`
					}
				})
			end
		end)
		
		return
	end
end

function MainViewLuauHeap.init(p5)
	-- upvalues: MemoizeFunction (copy), filterSnapshots (copy), FFlagLuauHeapProfilerFoundationUIModule (copy), HeapProfilerService (copy), Players (copy), HttpService (copy), RoactModule (copy)
	function p5.onUtilTabHeightChanged(UtilTabHeight)
		-- upvalues: p5 (copy)
		p5:setState({ utilTabHeight = UtilTabHeight })
	end
	
	p5.version = 0
	
	function p5.dispatchSetLuauHeapState(p6, p7)
		-- upvalues: p5 (copy)
		p5.version += 1
		p5.props.dispatchSetLuauHeapState(p6, p7)
	end
	
	function p5.onClientButton()
		-- upvalues: p5 (copy)
		p5.props.dispatchSetLuauHeapProfileTarget(true)
	end
	
	function p5.onServerButton()
		-- upvalues: p5 (copy)
		p5.props.dispatchSetLuauHeapProfileTarget(false)
	end
	
	p5.filterSnapshots = MemoizeFunction(filterSnapshots)
	
	function p5.onCreateSnapshot()
		-- upvalues: FFlagLuauHeapProfilerFoundationUIModule (upval), p5 (copy), HeapProfilerService (upval), Players (upval), HttpService (upval)
		if FFlagLuauHeapProfilerFoundationUIModule then
			p5:captureSnapshot()
			
			return
		end
		local ActiveState, ActiveState2 = p5:getActiveState()
		local Result = nil
		local Success = nil
		
		if ActiveState then
			Success, Result = pcall(HeapProfilerService.ClientRequestDataAsync, HeapProfilerService, Players.LocalPlayer)
		else
			Success, Result = pcall(HeapProfilerService.ServerRequestDataAsync, HeapProfilerService)
		end
		if Success then
			local Data = HttpService:JSONDecode(Result)
			local Report = Data.Report
			Report.Refs = Data.Refs
			local Copy = table.clone(ActiveState2)
			table.insert(Copy.snapshots, Report)
			Copy.active = #Copy.snapshots
			p5.dispatchSetLuauHeapState(ActiveState, Copy)
			
			return
		else
			warn(Result)
		end
	end
	
	function p5.onClearSnapshots()
		-- upvalues: p5 (copy), FFlagLuauHeapProfilerFoundationUIModule (upval)
		local ActiveState, ActiveState2 = p5:getActiveState()
		local Copy = table.clone(ActiveState2)
		
		if FFlagLuauHeapProfilerFoundationUIModule then
			Copy.snapshots = {}
			Copy.compare = 0
		else
			table.clear(Copy.snapshots)
		end
		Copy.active = 0
		p5.dispatchSetLuauHeapState(ActiveState, Copy)
	end
	
	p5.utilRef = RoactModule.createRef()
	p5.state = { searchTerm = nil, utilTabHeight = 0 }
	
	if FFlagLuauHeapProfilerFoundationUIModule then
		p5.foundationRootRef = RoactModule.createRef()
		p5.captureRequests = {}
		p5.state.clientCapture = { isLoading = false }
		p5.state.serverCapture = { isLoading = false }
	end
	function p5.onSearchTermChanged(SearchTerm)
		-- upvalues: p5 (copy), RoactModule (upval)
		if SearchTerm == nil or SearchTerm == "" then
			p5:setState({ searchTerm = RoactModule.None })
			
			return
		else
			p5:setState({ searchTerm = SearchTerm })
		end
	end
end

function MainViewLuauHeap.didMount(p5)
	-- upvalues: FFlagLuauHeapProfilerFoundationUIModule (copy)
	if FFlagLuauHeapProfilerFoundationUIModule then
		local ScreenGui = p5.foundationRootRef.current:FindFirstAncestorWhichIsA("ScreenGui")
		
		if ScreenGui then
			p5.screenGui = ScreenGui
			p5.previousZIndexBehavior = ScreenGui.ZIndexBehavior
			ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			p5:setState({ overlayGui = ScreenGui })
		end
		p5.utilSizeConnection = p5.utilRef.current:GetPropertyChangedSignal("Size"):Connect(function()
			-- upvalues: p5 (copy)
			p5.onUtilTabHeightChanged(p5.utilRef.current.Size.Y.Offset)
		end)
	end
	p5:setState({ utilTabHeight = p5.utilRef.current.Size.Y.Offset })
end

function MainViewLuauHeap.willUnmount(p5)
	-- upvalues: FFlagLuauHeapProfilerFoundationUIModule (copy)
	if FFlagLuauHeapProfilerFoundationUIModule then
		table.clear(p5.captureRequests)
		
		if p5.screenGui then
			p5.screenGui.ZIndexBehavior = p5.previousZIndexBehavior
		end
		if p5.utilSizeConnection then
			p5.utilSizeConnection:Disconnect()
		end
	end
end

function MainViewLuauHeap.didUpdate(p5)
	local Size = p5.utilRef.current.Size
	
	if Size.Y.Offset ~= p5.state.utilTabHeight then
		p5:setState({ utilTabHeight = Size.Y.Offset })
	end
end

function MainViewLuauHeap.render(p5)
	-- upvalues: FFlagLuauHeapProfilerFoundationUIModule (copy), RoactModule (copy), FoundationModule (copy), UtilAndTabModule (copy), LuauHeapViewModule (copy), ConstantsModule (copy), MainRowPadding (copy), BoxButtonModule (copy)
	if FFlagLuauHeapProfilerFoundationUIModule then
		local ActiveState, ActiveState2 = p5:getActiveState()
		local ClientCapture = if ActiveState then p5.state.clientCapture else p5.state.serverCapture
		
		return RoactModule.createElement(FoundationModule.OverlayProvider, { gui = p5.state.overlayGui }, {
			OverlayStyle = if p5.state.overlayGui then RoactModule.createElement(RoactModule.Portal, { target = p5.state.overlayGui }, {
				Style = RoactModule.createElement("StyleLink", {
					Name = "LuauHeapOverlayStyle",
					StyleSheet = p5.props.styleSheet
				})
			}) else nil,
			Content = RoactModule.createElement(FoundationModule.View, {
				tag = "col gap-small padding-small bg-surface-100",
				LayoutOrder = 3,
				testId = "--luau-heap-profiler",
				Size = p5.props.size,
				ref = p5.foundationRootRef
			}, {
				UtilAndTab = RoactModule.createElement(UtilAndTabModule, {
					layoutOrder = 1,
					windowWidth = p5.props.size.X.Offset - p5.props.tokens.Gap.Small * 2,
					formFactor = p5.props.formFactor,
					tabList = p5.props.tabList,
					isClientView = ActiveState,
					onClientButton = p5.onClientButton,
					onServerButton = p5.onServerButton,
					onSearchTermChanged = p5.onSearchTermChanged,
					searchTerm = p5.state.searchTerm,
					refForParent = p5.utilRef,
					onHeightChanged = p5.onUtilTabHeightChanged
				}),
				LuauHeapView = RoactModule.createElement(LuauHeapViewModule, {
					layoutOrder = 2,
					size = UDim2.fromScale(1, 0),
					data = p5.filterSnapshots(ActiveState2.snapshots, p5.state.searchTerm, p5.version),
					activeSnapshot = ActiveState2.active,
					compareSnapshot = ActiveState2.compare,
					onCreateSnapshot = p5.onCreateSnapshot,
					onClearSnapshots = p5.onClearSnapshots,
					captureTarget = if ClientCapture.isLoading then if ActiveState then "Client" else "Server" else nil,
					captureError = ClientCapture.error,
					searchTerm = p5.state.searchTerm,
					tokens = p5.props.tokens
				})
			})
		})
	else
		local Size = p5.props.size
		local FormFactor = p5.props.formFactor
		local TabList = p5.props.tabList
		local UtilTabHeight = p5.state.utilTabHeight
		local ActiveState1, ActiveState2_1 = p5:getActiveState()
		
		return RoactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			LayoutOrder = 3,
			Size = Size,
			BackgroundColor3 = ConstantsModule.Color.BaseGray
		}, {
			UIListLayout = RoactModule.createElement("UIListLayout", {
				Padding = UDim.new(0, MainRowPadding),
				SortOrder = Enum.SortOrder.LayoutOrder
			}),
			UtilAndTab = RoactModule.createElement(UtilAndTabModule, {
				layoutOrder = 1,
				windowWidth = Size.X.Offset,
				formFactor = FormFactor,
				tabList = TabList,
				isClientView = ActiveState1,
				onClientButton = p5.onClientButton,
				onServerButton = p5.onServerButton,
				refForParent = p5.utilRef,
				onHeightChanged = p5.onUtilTabHeightChanged,
				onSearchTermChanged = p5.onSearchTermChanged
			}, {
				RoactModule.createElement(BoxButtonModule, {
					text = "Create Snapshot",
					onClicked = p5.onCreateSnapshot
				}),
				RoactModule.createElement(BoxButtonModule, {
					text = "Clear Snapshots",
					onClicked = p5.onClearSnapshots
				})
			}),
			LuauHeapView = RoactModule.createElement(LuauHeapViewModule, {
				layoutOrder = 2,
				size = UDim2.new(1, 0, 1, -UtilTabHeight),
				data = p5.filterSnapshots(ActiveState2_1.snapshots, p5.state.searchTerm, p5.version),
				activeSnapshot = ActiveState2_1.active,
				compareSnapshot = ActiveState2_1.compare
			})
		})
	end
end

local v1 = RoactRoduxModule.UNSTABLE_connect2(function(p5, _)
	return {
		isClientView = p5.LuauHeap.isClientView,
		client = p5.LuauHeap.client,
		server = p5.LuauHeap.server
	}
end, function(Callback)
	-- upvalues: SetLuauHeapStateModule (copy), SetLuauHeapProfileTargetModule (copy)
	return {
		dispatchSetLuauHeapState = function(p5, p6)
			-- upvalues: Callback (copy), SetLuauHeapStateModule (upval)
			Callback(SetLuauHeapStateModule(p5, p6))
		end,
		dispatchSetLuauHeapProfileTarget = function(p5)
			-- upvalues: Callback (copy), SetLuauHeapProfileTargetModule (upval)
			Callback(SetLuauHeapProfileTargetModule(p5))
		end
	}
end)(if FFlagLuauHeapProfilerFoundationUIModule then MainViewLuauHeap else DataConsumerModule(MainViewLuauHeap, "LuauHeapData"))

local function ThemedMainView(p5)
	-- upvalues: FoundationModule (copy), RoactModule (copy), v1 (copy)
	return RoactModule.createElement(v1, {
		size = p5.size,
		formFactor = p5.formFactor,
		tabList = p5.tabList,
		tokens = FoundationModule.Hooks.useTokens(),
		styleSheet = FoundationModule.Hooks.useStyleSheet()
	})
end

local function FoundationMainView(p5)
	-- upvalues: ReactModule (copy), ReactFocusNavigationModule (copy), RoactModule (copy), FoundationModule (copy), FocusNavigationUtilsModule (copy), ThemedMainView (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	ReactModule.useEffect(function()
		-- upvalues: ReactFocusNavigationModule (upval), UseStateResult2 (copy)
		local NewResult = ReactFocusNavigationModule.FocusNavigationService.new(ReactFocusNavigationModule.EngineInterface.CoreGui)
		UseStateResult2(NewResult)
		
		return function()
			-- upvalues: NewResult (copy)
			NewResult:teardown()
		end
	end, {})
	
	return RoactModule.createElement(FoundationModule.FoundationProvider, { colorMode = FoundationModule.Enums.ColorMode.Dark }, {
		FocusNavigation = RoactModule.createElement(ReactFocusNavigationModule.FocusNavigationContext.Provider, { value = UseStateResult }, {
			Registry = RoactModule.createElement(FocusNavigationUtilsModule.FocusNavigableSurfaceRegistry.Provider, nil, { View = RoactModule.createElement(ThemedMainView, p5) })
		})
	})
end

return if FFlagLuauHeapProfilerFoundationUIModule then FoundationMainView else v1