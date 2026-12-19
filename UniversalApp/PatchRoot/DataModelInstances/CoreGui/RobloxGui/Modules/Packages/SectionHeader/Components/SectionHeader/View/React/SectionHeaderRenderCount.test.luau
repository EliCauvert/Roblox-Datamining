local Parent = script:FindFirstAncestor("Components").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Tbl = { SectionHeaderView = 0, Foundation = 0, Rows = 0 }

local function wrapCounting(Callback, p1)
	-- upvalues: Parent (copy), Tbl (copy)
	if type(Callback) ~= "table" then
		return function(...)
			-- upvalues: Tbl (upval), p1 (copy), Callback (copy)
			Tbl[p1] += 1
			
			return Callback(...)
		end
	end
	local TypedReactModule = require(Parent.TypedReact.TypedReact)
	local TypeFunction = Callback.type
	
	if type(TypeFunction) == "table" then
		local RenderFunction = TypeFunction.render
		
		return TypedReactModule.memo(TypedReactModule.forwardRef(function(p2, ...)
			-- upvalues: Tbl (upval), p1 (copy), RenderFunction (copy)
			Tbl[p1] += 1
			
			return RenderFunction(p2, ...)
		end), Callback.compare)
	else
		return TypedReactModule.memo(function(...)
			-- upvalues: Tbl (upval), p1 (copy), TypeFunction (copy)
			Tbl[p1] += 1
			
			return TypeFunction(...)
		end, Callback.compare)
	end
end

local function _(p1, p2)
	-- upvalues: JestGlobalsModule (copy), wrapCounting (copy)
	JestGlobalsModule.jest.mock(p1, function()
		-- upvalues: wrapCounting (upval), JestGlobalsModule (upval), p1 (copy), p2 (copy)
		return wrapCounting(JestGlobalsModule.jest.requireActual(p1), p2)
	end)
end

local SectionHeaderView = Parent.SectionHeader.Components.SectionHeader.View.React.SectionHeaderView
local v1 = "SectionHeaderView"
JestGlobalsModule.jest.mock(SectionHeaderView, function()
	-- upvalues: wrapCounting (copy), JestGlobalsModule (copy), SectionHeaderView (copy), v1 (copy)
	return wrapCounting(JestGlobalsModule.jest.requireActual(SectionHeaderView), v1)
end)
local TextIconRowView = Parent.TextIconRow.Components.TextIconRow.View.React.TextIconRowView
local v2 = "Rows"
JestGlobalsModule.jest.mock(TextIconRowView, function()
	-- upvalues: wrapCounting (copy), JestGlobalsModule (copy), TextIconRowView (copy), v2 (copy)
	return wrapCounting(JestGlobalsModule.jest.requireActual(TextIconRowView), v2)
end)
JestGlobalsModule.jest.mock(Parent.Foundation, function()
	-- upvalues: JestGlobalsModule (copy), Parent (copy), wrapCounting (copy)
	local RequireActualResult = JestGlobalsModule.jest.requireActual(Parent.Foundation)
	
	return (setmetatable({
		View = wrapCounting(RequireActualResult.View, "Foundation"),
		Text = wrapCounting(RequireActualResult.Text, "Foundation"),
		Image = wrapCounting(RequireActualResult.Image, "Foundation")
	}, { __index = RequireActualResult }))
end)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SectionHeaderModule = require(Parent.SectionHeader.Components.SectionHeader)
local SignalsModule = require(Parent.Signals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local Callback1 = nil
JestGlobalsModule.beforeEach(function()
	-- upvalues: Tbl (copy)
	Tbl.SectionHeaderView = 0
	Tbl.Foundation = 0
	Tbl.Rows = 0
end)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), Callback1 (ref)
	ReactTestingLibraryModule.cleanup()
	
	if Callback1 then
		Callback1()
		Callback1 = nil
	end
end)

local function mountAndChangeTitle()
	-- upvalues: Callback (copy), CreateViewModelParentModule (copy), Callback1 (ref), SignalsModule (copy), SectionHeaderModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), Tbl (copy)
	Callback({ viewport = Vector2.new(500, 800) })
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
	Callback1 = ViewModelParentModule2
	local Signal, Signal2 = SignalsModule.createSignal({ titleText = "Title", subtitleText = "Subtitle" })
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
		Header = TypedReactModule.createElement(SectionHeaderModule.react(), {
			viewModel = ViewModelParentModule.createChild(SectionHeaderModule.definition, Signal)(false)
		})
	}))
	local Copy = table.clone(Tbl)
	ReactTestingLibraryModule.act(function()
		-- upvalues: Signal2 (copy)
		Signal2({ titleText = "Other title", subtitleText = "Subtitle" })
	end)
	
	return Copy, table.clone(Tbl), RenderResult.queryByText("Other title") ~= nil
end

DescribeFunction("SectionHeader render counts", function()
	-- upvalues: ItFunction (copy), mountAndChangeTitle (copy), ExpectFunction (copy)
	ItFunction("SHOULD render the collection header's View once at mount and once for a title change (lua-apps CollectionHeader 1, 1)", function()
		-- upvalues: mountAndChangeTitle (upval), ExpectFunction (upval)
		local MountAndChangeTitleResult, MountAndChangeTitleResult2, MountAndChangeTitleResult3 = mountAndChangeTitle()
		print(`MEASURE collection: mount H={MountAndChangeTitleResult.SectionHeaderView} change H={MountAndChangeTitleResult2.SectionHeaderView}`)
		ExpectFunction(MountAndChangeTitleResult3).toBe(true)
		ExpectFunction(MountAndChangeTitleResult.SectionHeaderView).toBeLessThanOrEqual(1)
		ExpectFunction(MountAndChangeTitleResult2.SectionHeaderView - MountAndChangeTitleResult.SectionHeaderView).toBeLessThanOrEqual(1)
	end)
	ItFunction("SHOULD render the SDUI header's mount, the same component, at lua-apps' count (9)", function()
		-- upvalues: mountAndChangeTitle (upval), ExpectFunction (upval)
		local MountAndChangeTitleResult = mountAndChangeTitle()
		ExpectFunction(MountAndChangeTitleResult.SectionHeaderView + MountAndChangeTitleResult.Foundation + MountAndChangeTitleResult.Rows).toBeLessThanOrEqual(9)
	end)
	ItFunction("SHOULD render a title change over the whole subtree, Foundation included, at or below lua-apps' count (6)", function()
		-- upvalues: mountAndChangeTitle (upval), ExpectFunction (upval)
		local MountAndChangeTitleResult, MountAndChangeTitleResult2, MountAndChangeTitleResult3 = mountAndChangeTitle()
		local SectionHeaderViewDelta = MountAndChangeTitleResult2.SectionHeaderView - MountAndChangeTitleResult.SectionHeaderView
		local FoundationDelta = MountAndChangeTitleResult2.Foundation - MountAndChangeTitleResult.Foundation + MountAndChangeTitleResult2.Rows - MountAndChangeTitleResult.Rows
		print(`MEASURE sdui title change: Views={SectionHeaderViewDelta} Foundation+rows={FoundationDelta} (lua-apps {6}) mount Foundation={MountAndChangeTitleResult.Foundation}`)
		ExpectFunction(MountAndChangeTitleResult3).toBe(true)
		ExpectFunction(SectionHeaderViewDelta + FoundationDelta).toBeLessThanOrEqual(6)
	end)
end)