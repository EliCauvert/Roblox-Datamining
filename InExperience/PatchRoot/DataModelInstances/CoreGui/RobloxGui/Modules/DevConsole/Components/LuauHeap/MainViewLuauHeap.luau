-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 13.9ms ]]

local CorePackages = game:GetService("CorePackages")
local _ = game:GetService("ScriptContext")
local HttpService = game:GetService("HttpService")
local HeapProfilerService = game:GetService("HeapProfilerService")
local Players = game:GetService("Players")
local AppCommonLibModule = require(CorePackages.Workspace.Packages.AppCommonLib)
local RoactModule = require(CorePackages.Packages.Roact)
local ReactModule = require(CorePackages.Packages.React)
local RoactRoduxModule = require(CorePackages.Packages.RoactRodux)
local MemoizeFunction = AppCommonLibModule.memoize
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
		for _, Path in Copy.Paths do
			for _, Value in Path do
				local HasFoundAt2 = string.find(string.lower(Value), string.lower(Text), 1, true) ~= nil
				HasFoundAt = HasFoundAt or HasFoundAt2
			end
		end
	end
	if Copy.Roots ~= nil then
		local Roots = {}
		
		for _, Root in Copy.Roots do
			local Copy1 = table.clone(Root)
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
		
		for _, Child in Copy.Children do
			local FilterNodeResult = filterNode(table.clone(Child), Text)
			
			if FilterNodeResult then
				table.insert(Children, Child)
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
	
	for _, Value in MemcatBreakdown do
		if string.find(string.lower(Value.Name), string.lower(Text), 1, true) ~= nil then
			table.insert(List, (table.clone(Value)))
		end
	end
	return List
end

local function filterHeapReportGraph(Tbl, Text: string, A: number)
	-- upvalues: filterHeapReportGraph (copy)
	if Text == nil then
		return Tbl
	end
	local Copy = table.clone(Tbl)
	local Children = {}
	
	for _, Child in Copy.Children do
		local FilterHeapReportGraphResult = filterHeapReportGraph(Child, Text, A + 1)
		
		if FilterHeapReportGraphResult then
			table.insert(Children, FilterHeapReportGraphResult)
		end
	end
	Copy.Children = Children
	
	if A == 0 then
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
	
	for _, Value in List do
		if string.find(string.lower(Value), string.lower(Text), 1, true) ~= nil then
			table.insert(List1, Value)
		end
	end
	return if #List1 > 0 then List1 else nil
end

local function filterUniqueRefEntryPathList(Paths, Str)
	-- upvalues: filterUniqueRefEntryPath (copy)
	if Str == nil then
		return Paths
	end
	local List = {}
	
	for _, Path in Paths do
		local FilterUniqueRefEntryPathResult = filterUniqueRefEntryPath(Path, Str)
		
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
		
		for _, Path in Tbl.Paths do
			for _, Value in Path do
				if string.find(string.lower(Value), Lowered, 1, true) ~= nil then
					table.insert(Paths, Path)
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

local function filterUniqueRefReport(Tbl, p1)
	-- upvalues: filterUniqueRefEntry (copy), FFlagLuauHeapProfilerFoundationUIModule (copy)
	if p1 == nil or Tbl == nil then
		return Tbl
	end
	local Copy = table.clone(Tbl)
	local Roots = {}
	
	for _, Root in Copy.Roots do
		local FilterUniqueRefEntryResult = filterUniqueRefEntry(Root, p1)
		
		if FilterUniqueRefEntryResult then
			table.insert(Roots, FilterUniqueRefEntryResult)
		end
	end
	Copy.Roots = Roots
	
	if FFlagLuauHeapProfilerFoundationUIModule and Copy.UnparentedReferences then
		local UnparentedReferences = {}
		
		for _, UnparentedReference in Copy.UnparentedReferences do
			local FilterUniqueRefEntryResult = filterUniqueRefEntry(UnparentedReference, p1)
			
			if FilterUniqueRefEntryResult then
				table.insert(UnparentedReferences, FilterUniqueRefEntryResult)
			end
		end
		Copy.UnparentedReferences = UnparentedReferences
	end
	return Copy
end

local function filterSnapshots(List, p2, _)
	-- upvalues: filterHeapReportsStatEntryList (copy), filterHeapReportGraph (copy), filterUniqueRefReport (copy)
	if p2 == nil then
		return List
	end
	local List1 = {}
	
	for _, Value in List do
		local Copy = table.clone(Value)
		Copy.TagBreakdown = filterHeapReportsStatEntryList(Copy.TagBreakdown, p2)
		Copy.MemcatBreakdown = filterHeapReportsStatEntryList(Copy.MemcatBreakdown, p2)
		Copy.UserdataBreakdown = filterHeapReportsStatEntryList(Copy.UserdataBreakdown, p2)
		Copy.Graph = filterHeapReportGraph(Copy.Graph, p2, 0)
		
		if Copy.Refs then
			Copy.Refs = filterUniqueRefReport(Copy.Refs, p2)
		end
		table.insert(List1, Copy)
	end
	return List1
end

function MainViewLuauHeap.getState(p3, p4)
	return if p4 then p3.props.client else p3.props.server
end

function MainViewLuauHeap.getActiveState(p3)
	return p3.props.isClientView, p3:getState(p3.props.isClientView)
end

function MainViewLuauHeap.captureSnapshot(p3)
	-- upvalues: GetLuauHeapSnapshotModule (copy)
	local IsClientView = p3.props.isClientView
	local Client: string = if IsClientView then "Client" else "Server"
	local ClientCapture: string = if IsClientView then "clientCapture" else "serverCapture"
	
	if not p3.captureRequests[Client] then
		local CaptureRequest = {}
		p3.captureRequests[Client] = CaptureRequest
		p3:setState({ [ClientCapture] = { isLoading = true } })
		task.defer(function()
			-- upvalues: p3 (copy), Client (copy), CaptureRequest (copy), GetLuauHeapSnapshotModule (upval), IsClientView (copy), ClientCapture (copy)
			if p3.captureRequests[Client] ~= CaptureRequest then return end
			local Success, Result = pcall(GetLuauHeapSnapshotModule, IsClientView)
			
			if p3.captureRequests[Client] ~= CaptureRequest then return end
			p3.captureRequests[Client] = nil
			
			if Success then
				local Copy = table.clone(p3:getState(IsClientView))
				Copy.snapshots = table.clone(Copy.snapshots)
				table.insert(Copy.snapshots, Result)
				Copy.active = #Copy.snapshots
				p3.dispatchSetLuauHeapState(IsClientView, Copy)
				p3:setState({ [ClientCapture] = { isLoading = false } })
			else
				p3:setState({
					[ClientCapture] = {
						isLoading = false,
						error = `Could not capture the {Client} snapshot: {tostring(Result)}. Try again.`
					}
				})
			end
		end)
	end
end

function MainViewLuauHeap.init(p3)
	-- upvalues: MemoizeFunction (copy), filterSnapshots (copy), FFlagLuauHeapProfilerFoundationUIModule (copy), HeapProfilerService (copy), Players (copy), HttpService (copy), RoactModule (copy)
	function p3.onUtilTabHeightChanged(UtilTabHeight)
		-- upvalues: p3 (copy)
		p3:setState({ utilTabHeight = UtilTabHeight })
	end
	
	p3.version = 0
	
	function p3.dispatchSetLuauHeapState(p4, p5)
		-- upvalues: p3 (copy)
		p3.version += 1
		p3.props.dispatchSetLuauHeapState(p4, p5)
	end
	
	function p3.onClientButton()
		-- upvalues: p3 (copy)
		p3.props.dispatchSetLuauHeapProfileTarget(true)
	end
	
	function p3.onServerButton()
		-- upvalues: p3 (copy)
		p3.props.dispatchSetLuauHeapProfileTarget(false)
	end
	
	p3.filterSnapshots = MemoizeFunction(filterSnapshots)
	
	function p3.onCreateSnapshot()
		-- upvalues: FFlagLuauHeapProfilerFoundationUIModule (upval), p3 (copy), HeapProfilerService (upval), Players (upval), HttpService (upval)
		if FFlagLuauHeapProfilerFoundationUIModule then
			p3:captureSnapshot()
			
			return
		end
		local ActiveState, ActiveState2 = p3:getActiveState()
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
			p3.dispatchSetLuauHeapState(ActiveState, Copy)
		else
			warn(Result)
		end
	end
	
	function p3.onClearSnapshots()
		-- upvalues: p3 (copy), FFlagLuauHeapProfilerFoundationUIModule (upval)
		local ActiveState, ActiveState2 = p3:getActiveState()
		local Copy = table.clone(ActiveState2)
		
		if FFlagLuauHeapProfilerFoundationUIModule then
			Copy.snapshots = {}
			Copy.compare = 0
		else
			table.clear(Copy.snapshots)
		end
		Copy.active = 0
		p3.dispatchSetLuauHeapState(ActiveState, Copy)
	end
	
	p3.utilRef = RoactModule.createRef()
	p3.state = { searchTerm = nil, utilTabHeight = 0 }
	
	if FFlagLuauHeapProfilerFoundationUIModule then
		p3.foundationRootRef = RoactModule.createRef()
		p3.captureRequests = {}
		p3.state.clientCapture = { isLoading = false }
		p3.state.serverCapture = { isLoading = false }
	end
	function p3.onSearchTermChanged(SearchTerm)
		-- upvalues: p3 (copy), RoactModule (upval)
		if SearchTerm == nil or SearchTerm == "" then
			p3:setState({ searchTerm = RoactModule.None })
		else
			p3:setState({ searchTerm = SearchTerm })
		end
	end
end

function MainViewLuauHeap.didMount(p3)
	-- upvalues: FFlagLuauHeapProfilerFoundationUIModule (copy)
	if FFlagLuauHeapProfilerFoundationUIModule then
		local ScreenGui = p3.foundationRootRef.current:FindFirstAncestorWhichIsA("ScreenGui")
		
		if ScreenGui then
			p3.screenGui = ScreenGui
			p3.previousZIndexBehavior = ScreenGui.ZIndexBehavior
			ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			p3:setState({ overlayGui = ScreenGui })
		end
		p3.utilSizeConnection = p3.utilRef.current:GetPropertyChangedSignal("Size"):Connect(function()
			-- upvalues: p3 (copy)
			p3.onUtilTabHeightChanged(p3.utilRef.current.Size.Y.Offset)
		end)
	end
	p3:setState({ utilTabHeight = p3.utilRef.current.Size.Y.Offset })
end

function MainViewLuauHeap.willUnmount(p3)
	-- upvalues: FFlagLuauHeapProfilerFoundationUIModule (copy)
	if FFlagLuauHeapProfilerFoundationUIModule then
		table.clear(p3.captureRequests)
		
		if p3.screenGui then
			p3.screenGui.ZIndexBehavior = p3.previousZIndexBehavior
		end
		if p3.utilSizeConnection then
			p3.utilSizeConnection:Disconnect()
		end
	end
end

function MainViewLuauHeap.didUpdate(p3)
	local Size = p3.utilRef.current.Size
	
	if Size.Y.Offset ~= p3.state.utilTabHeight then
		p3:setState({ utilTabHeight = Size.Y.Offset })
	end
end

function MainViewLuauHeap.render(p3)
	-- upvalues: FFlagLuauHeapProfilerFoundationUIModule (copy), RoactModule (copy), FoundationModule (copy), UtilAndTabModule (copy), LuauHeapViewModule (copy), ConstantsModule (copy), MainRowPadding (copy), BoxButtonModule (copy)
	if FFlagLuauHeapProfilerFoundationUIModule then
		local ActiveState, ActiveState2 = p3:getActiveState()
		local ClientCapture = if ActiveState then p3.state.clientCapture else p3.state.serverCapture
		
		return RoactModule.createElement(FoundationModule.OverlayProvider, { gui = p3.state.overlayGui }, {
			OverlayStyle = if p3.state.overlayGui then RoactModule.createElement(RoactModule.Portal, { target = p3.state.overlayGui }, {
				Style = RoactModule.createElement("StyleLink", {
					Name = "LuauHeapOverlayStyle",
					StyleSheet = p3.props.styleSheet
				})
			}) else nil,
			Content = RoactModule.createElement(FoundationModule.View, {
				tag = "col gap-small padding-small bg-surface-100",
				LayoutOrder = 3,
				testId = "--luau-heap-profiler",
				Size = p3.props.size,
				ref = p3.foundationRootRef
			}, {
				UtilAndTab = RoactModule.createElement(UtilAndTabModule, {
					layoutOrder = 1,
					windowWidth = p3.props.size.X.Offset - p3.props.tokens.Gap.Small * 2,
					formFactor = p3.props.formFactor,
					tabList = p3.props.tabList,
					isClientView = ActiveState,
					onClientButton = p3.onClientButton,
					onServerButton = p3.onServerButton,
					onSearchTermChanged = p3.onSearchTermChanged,
					searchTerm = p3.state.searchTerm,
					refForParent = p3.utilRef,
					onHeightChanged = p3.onUtilTabHeightChanged
				}),
				LuauHeapView = RoactModule.createElement(LuauHeapViewModule, {
					layoutOrder = 2,
					size = UDim2.fromScale(1, 0),
					data = p3.filterSnapshots(ActiveState2.snapshots, p3.state.searchTerm, p3.version),
					activeSnapshot = ActiveState2.active,
					compareSnapshot = ActiveState2.compare,
					onCreateSnapshot = p3.onCreateSnapshot,
					onClearSnapshots = p3.onClearSnapshots,
					captureTarget = if ClientCapture.isLoading then if ActiveState then "Client" else "Server" else nil,
					captureError = ClientCapture.error,
					searchTerm = p3.state.searchTerm,
					tokens = p3.props.tokens
				})
			})
		})
	else
		local Size = p3.props.size
		local FormFactor = p3.props.formFactor
		local TabList = p3.props.tabList
		local UtilTabHeight = p3.state.utilTabHeight
		local ActiveState1, ActiveState2_1 = p3:getActiveState()
		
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
				onClientButton = p3.onClientButton,
				onServerButton = p3.onServerButton,
				refForParent = p3.utilRef,
				onHeightChanged = p3.onUtilTabHeightChanged,
				onSearchTermChanged = p3.onSearchTermChanged
			}, {
				RoactModule.createElement(BoxButtonModule, {
					text = "Create Snapshot",
					onClicked = p3.onCreateSnapshot
				}),
				RoactModule.createElement(BoxButtonModule, {
					text = "Clear Snapshots",
					onClicked = p3.onClearSnapshots
				})
			}),
			LuauHeapView = RoactModule.createElement(LuauHeapViewModule, {
				layoutOrder = 2,
				size = UDim2.new(1, 0, 1, -UtilTabHeight),
				data = p3.filterSnapshots(ActiveState2_1.snapshots, p3.state.searchTerm, p3.version),
				activeSnapshot = ActiveState2_1.active,
				compareSnapshot = ActiveState2_1.compare
			})
		})
	end
end

local v1 = RoactRoduxModule.UNSTABLE_connect2(function(p3, _)
	return {
		isClientView = p3.LuauHeap.isClientView,
		client = p3.LuauHeap.client,
		server = p3.LuauHeap.server
	}
end, function(Callback)
	-- upvalues: SetLuauHeapStateModule (copy), SetLuauHeapProfileTargetModule (copy)
	return {
		dispatchSetLuauHeapState = function(p3, p4)
			-- upvalues: Callback (copy), SetLuauHeapStateModule (upval)
			Callback(SetLuauHeapStateModule(p3, p4))
		end,
		dispatchSetLuauHeapProfileTarget = function(p3)
			-- upvalues: Callback (copy), SetLuauHeapProfileTargetModule (upval)
			Callback(SetLuauHeapProfileTargetModule(p3))
		end
	}
end)(if FFlagLuauHeapProfilerFoundationUIModule then MainViewLuauHeap else DataConsumerModule(MainViewLuauHeap, "LuauHeapData"))

local function ThemedMainView(p3)
	-- upvalues: FoundationModule (copy), RoactModule (copy), v1 (copy)
	return RoactModule.createElement(v1, {
		size = p3.size,
		formFactor = p3.formFactor,
		tabList = p3.tabList,
		tokens = FoundationModule.Hooks.useTokens(),
		styleSheet = FoundationModule.Hooks.useStyleSheet()
	})
end

local function FoundationMainView(p3)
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
			Registry = RoactModule.createElement(FocusNavigationUtilsModule.FocusNavigableSurfaceRegistry.Provider, nil, { View = RoactModule.createElement(ThemedMainView, p3) })
		})
	})
end

return if FFlagLuauHeapProfilerFoundationUIModule then FoundationMainView else v1