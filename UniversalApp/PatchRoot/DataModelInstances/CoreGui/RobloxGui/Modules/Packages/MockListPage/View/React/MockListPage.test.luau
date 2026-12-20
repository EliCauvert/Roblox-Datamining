local GuiService = game:GetService("GuiService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local MockListPage = script:FindFirstAncestor("MockListPage")
local Parent = MockListPage.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local CreateSettleWithActModule = require(Parent.Dev.HostDev.createSettleWithAct)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local TestEntriesModule = require(Parent.Dev.AppShellDev.View.React.testEntries)
local FoundationModule = require(Parent.Foundation)
local GetSeenLedgersFunction = require(Parent.Impressions.getSeenLedgers).getSeenLedgers
local ImpressionsConstantsModule = require(Parent.Impressions.ImpressionsConstants)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local ListItemsOfModule = require(Parent.PageRuntime.listItemsOf)
local PageOfModule = require(Parent.PageRuntime.pageOf)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local ReactResult = require(MockListPage.MockListPage).react()
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local List = {}
local ActFunction = ReactTestingLibraryModule.act
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = CreateSettleWithActModule(ActFunction)
local InstallFunction = v1.install
local Callback2 = TestEntriesModule(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: List (ref), ReactTestingLibraryModule (copy)
	for _, value in List do
		value()
	end
	List = {}
	ReactTestingLibraryModule.cleanup()
end)
local Callback1 = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function _()
	-- upvalues: CreateChromeLayoutStoreModule (copy)
	local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
	ChromeLayoutStoreModule.setHeight(56)
	ChromeLayoutStoreModule.setScrollAwayHeight(56)
	ChromeLayoutStoreModule.setLiveHeight(56)
	
	return ChromeLayoutStoreModule
end

local function render(ChromeLayout)
	-- upvalues: Callback1 (copy), InstallFunction (copy), Callback2 (copy), MockListPage (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactResult (copy), Callback (copy), PageOfModule (copy), ExpectFunction (copy)
	local CallbackResult = Callback1()
	InstallFunction()
	local List = {}
	local CallbackResult1 = Callback2(require(MockListPage.MockListPage), {
		chromeLayout = ChromeLayout,
		defaultFocusRef = function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1 or false)
		end
	})
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Host = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(700, 500)
		}, { Page = CallbackResult1.element(ReactResult) })
	}))
	local ScrollingFrame = nil
	Callback(function()
		-- upvalues: ScrollingFrame (ref), PageOfModule (upval), CallbackResult1 (copy), ExpectFunction (upval), RenderResult (copy)
		ScrollingFrame = PageOfModule(CallbackResult1.viewModel).scrollStore.getScrollingFrame(false)
		ExpectFunction(ScrollingFrame).never.toBeNil()
		ExpectFunction(RenderResult.queryByTestId("MockListPageRow_row-1")).never.toBeNil()
	end)
	
	return CallbackResult1, RenderResult, ScrollingFrame, List, CallbackResult
end

local _ = function(p1): string
	return `MockListPageRow_row-{p1}`
end

local _ = function(p1)
	-- upvalues: ReactTestingLibraryModule (copy)
	return ReactTestingLibraryModule.within(p1.getByTestId(`MockListPageRow_row-{1}`)).getAllByTestId("MockListCell")[1].Parent
end

local _ = function(ScrollFrame, Y, p1)
	-- upvalues: ActFunction (copy), Callback (copy)
	ActFunction(function()
		-- upvalues: ScrollFrame (copy), Y (copy)
		ScrollFrame.CanvasPosition = Vector2.new(0, Y)
	end)
	Callback(p1)
end

DescribeFunction("MockListPage", function()
	-- upvalues: ItFunction (copy), render (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy), ActFunction (copy), Callback (copy), DescribeFunction (copy), GetSeenLedgersFunction (copy), CreateChromeLayoutStoreModule (copy), ImpressionsConstantsModule (copy), ListItemsOfModule (copy), UserGameSettings (copy), List (ref), GuiService (copy), DeliverSignalsModule (copy)
	ItFunction("keeps a carousel row's offset across a recycle", function()
		-- upvalues: render (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), ActFunction (upval), Callback (upval)
		local _, RenderResult2, RenderResult3 = render()
		local Parent = ReactTestingLibraryModule.within(RenderResult2.getByTestId(`MockListPageRow_row-{1}`)).getAllByTestId("MockListCell")[1].Parent
		ExpectFunction(Parent).never.toBeNil()
		ActFunction(function()
			-- upvalues: Parent (copy)
			Parent.CanvasPosition = Vector2.new(240, 0)
		end)
		local X = Parent.CanvasPosition.X
		ExpectFunction(X).toBeGreaterThan(0)
		
		local function v35()
			-- upvalues: ExpectFunction (upval), RenderResult2 (copy)
			ExpectFunction(RenderResult2.queryByTestId(`MockListPageRow_row-{1}`)).toBeNil()
		end
		
		local Y = 20000
		ActFunction(function()
			-- upvalues: RenderResult3 (copy), Y (copy)
			RenderResult3.CanvasPosition = Vector2.new(0, Y)
		end)
		Callback(v35)
		
		local function v37()
			-- upvalues: ExpectFunction (upval), RenderResult2 (copy)
			ExpectFunction(RenderResult2.queryByTestId(`MockListPageRow_row-{1}`)).never.toBeNil()
		end
		
		local Y1 = 0
		ActFunction(function()
			-- upvalues: RenderResult3 (copy), Y1 (copy)
			RenderResult3.CanvasPosition = Vector2.new(0, Y1)
		end)
		Callback(v37)
		Callback(function()
			-- upvalues: RenderResult2 (copy), ReactTestingLibraryModule (upval), ExpectFunction (upval), X (copy)
			ExpectFunction(ReactTestingLibraryModule.within(RenderResult2.getByTestId(`MockListPageRow_row-{1}`)).getAllByTestId("MockListCell")[1].Parent.CanvasPosition.X).toBe(X)
		end)
	end, 30000)
	ItFunction("points the default focus target at row 1's frame, clears it on a recycle and re-points it on the next bind", function()
		-- upvalues: render (upval), ExpectFunction (upval), ActFunction (upval), Callback (upval)
		local _, RenderResult2, RenderResult3, RenderResult4 = render()
		ExpectFunction(#RenderResult4).toBe(1)
		ExpectFunction(RenderResult4[1]:IsAncestorOf((RenderResult2.getByTestId(`MockListPageRow_row-{1}`)))).toBe(true)
		
		local function v43()
			-- upvalues: ExpectFunction (upval), RenderResult2 (copy)
			ExpectFunction(RenderResult2.queryByTestId(`MockListPageRow_row-{1}`)).toBeNil()
		end
		
		local Y = 20000
		ActFunction(function()
			-- upvalues: RenderResult3 (copy), Y (copy)
			RenderResult3.CanvasPosition = Vector2.new(0, Y)
		end)
		Callback(v43)
		ExpectFunction(RenderResult4[#RenderResult4]).toBe(false)
		
		local function v45()
			-- upvalues: ExpectFunction (upval), RenderResult2 (copy)
			ExpectFunction(RenderResult2.queryByTestId(`MockListPageRow_row-{1}`)).never.toBeNil()
		end
		
		local Y1 = 0
		ActFunction(function()
			-- upvalues: RenderResult3 (copy), Y1 (copy)
			RenderResult3.CanvasPosition = Vector2.new(0, Y1)
		end)
		Callback(v45)
		ExpectFunction(RenderResult4[#RenderResult4]:IsAncestorOf((RenderResult2.getByTestId(`MockListPageRow_row-{1}`)))).toBe(true)
	end, 30000)
	DescribeFunction("impressions", function()
		-- upvalues: ItFunction (upval), render (upval), Callback (upval), ExpectFunction (upval), ActFunction (upval), GetSeenLedgersFunction (upval), CreateChromeLayoutStoreModule (upval), ImpressionsConstantsModule (upval)
		local function _(p1)
			return p1.viewModel.seenRows(false)
		end
		
		ItFunction("does not report a recycled row again", function()
			-- upvalues: render (upval), Callback (upval), ExpectFunction (upval), ActFunction (upval)
			local RenderResult, RenderResult2, RenderResult3 = render()
			Callback(function()
				-- upvalues: ExpectFunction (upval), RenderResult (copy)
				ExpectFunction(#RenderResult.viewModel.seenRows(false)).toBeGreaterThan(0)
			end)
			local Count = #RenderResult.viewModel.seenRows(false)
			
			local function v52()
				-- upvalues: ExpectFunction (upval), RenderResult2 (copy)
				ExpectFunction(RenderResult2.queryByTestId(`MockListPageRow_row-{1}`)).toBeNil()
			end
			
			local Y = 20000
			ActFunction(function()
				-- upvalues: RenderResult3 (copy), Y (copy)
				RenderResult3.CanvasPosition = Vector2.new(0, Y)
			end)
			Callback(v52)
			
			local function v54()
				-- upvalues: ExpectFunction (upval), RenderResult2 (copy)
				ExpectFunction(RenderResult2.queryByTestId(`MockListPageRow_row-{1}`)).never.toBeNil()
			end
			
			local Y1 = 0
			ActFunction(function()
				-- upvalues: RenderResult3 (copy), Y1 (copy)
				RenderResult3.CanvasPosition = Vector2.new(0, Y1)
			end)
			Callback(v54)
			local t = {}
			
			for _, value in RenderResult.viewModel.seenRows(false) do
				t[value] = (t[value] or 0) + 1
			end
			for i, value1 in t do
				ExpectFunction(`row {i} reported {value1}x`).toBe(`row {i} reported 1x`)
			end
			ExpectFunction(#RenderResult.viewModel.seenRows(false)).toBeGreaterThanOrEqual(Count)
		end, 30000)
		ItFunction("releases the entry's seen ledger when the entry ends", function()
			-- upvalues: render (upval), Callback (upval), ExpectFunction (upval), GetSeenLedgersFunction (upval)
			local RenderResult = render()
			Callback(function()
				-- upvalues: ExpectFunction (upval), RenderResult (copy)
				ExpectFunction(#RenderResult.viewModel.seenRows(false)).toBeGreaterThan(0)
			end)
			local Key = RenderResult.entry.key
			local SeenRowsResultEntry = RenderResult.viewModel.seenRows(false)[1]
			ExpectFunction(GetSeenLedgersFunction().get(Key).record("MockListPage.Rows", "MockListPageRows", nil).seen[SeenRowsResultEntry]).toBe(true)
			RenderResult.dispose()
			ExpectFunction(GetSeenLedgersFunction().get(Key).record("MockListPage.Rows", "MockListPageRows", nil).seen[SeenRowsResultEntry]).toBeNil()
		end, 30000)
		ItFunction("does not see a row under the chrome clip", function()
			-- upvalues: CreateChromeLayoutStoreModule (upval), render (upval), Callback (upval), ExpectFunction (upval), ActFunction (upval), ImpressionsConstantsModule (upval)
			local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
			ChromeLayoutStoreModule.setHeight(56)
			ChromeLayoutStoreModule.setScrollAwayHeight(56)
			ChromeLayoutStoreModule.setLiveHeight(56)
			local RenderResult, RenderResult2, RenderResult3, _, RenderResult5 = render(ChromeLayoutStoreModule)
			local Y = RenderResult2.getByTestId("PageList").AbsolutePosition.Y
			Callback(function()
				-- upvalues: ExpectFunction (upval), RenderResult (copy)
				ExpectFunction(#RenderResult.viewModel.seenRows(false)).toBeGreaterThan(0)
			end)
			local t = {}
			
			for _, value in RenderResult.viewModel.seenRows(false) do
				t[value] = true
				ExpectFunction(Y <= RenderResult2.getByTestId(`MockListPageRow_row-{value}`).AbsolutePosition.Y).toBe(true)
			end
			local function v68()
				-- upvalues: ExpectFunction (upval), RenderResult3 (copy)
				ExpectFunction(RenderResult3.CanvasPosition.Y).toBe(400)
			end
			
			local Y1 = 400
			ActFunction(function()
				-- upvalues: RenderResult3 (copy), Y1 (copy)
				RenderResult3.CanvasPosition = Vector2.new(0, Y1)
			end)
			Callback(v68)
			local List = {}
			local List1 = {}
			Callback(function()
				-- upvalues: RenderResult5 (copy), ImpressionsConstantsModule (upval), List (ref), List1 (ref), RenderResult2 (copy), Y (copy), ExpectFunction (upval), RenderResult (copy)
				RenderResult5.advance(ImpressionsConstantsModule.SCAN_INTERVAL_SEC)
				List = {}
				List1 = {}
				
				for i = 1, 40 do
					local QueryByTestIdResult = RenderResult2.queryByTestId(`MockListPageRow_row-{i}`)
					
					if QueryByTestIdResult ~= nil then
						if QueryByTestIdResult.AbsolutePosition.Y + QueryByTestIdResult.AbsoluteSize.Y <= Y then
							table.insert(List, i)
						elseif Y <= QueryByTestIdResult.AbsolutePosition.Y then
							table.insert(List1, i)
						end
					end
				end
				ExpectFunction(#List).toBeGreaterThan(0)
				ExpectFunction(#List1).toBeGreaterThan(0)
				ExpectFunction(table.find(RenderResult.viewModel.seenRows(false), List1[1])).never.toBeNil()
			end)
			
			for _, value1 in List do
				if not t[value1] then
					ExpectFunction(table.find(RenderResult.viewModel.seenRows(false), value1)).toBeNil()
				end
			end
		end, 30000)
	end)
	ItFunction("loads more rows when the list reaches its end", function()
		-- upvalues: render (upval), ListItemsOfModule (upval), ActFunction (upval), Callback (upval), ExpectFunction (upval)
		local RenderResult, _, RenderResult3 = render()
		local ListItemsOfModuleResult = ListItemsOfModule(RenderResult.viewModel)
		local Count = #ListItemsOfModuleResult(false)
		ActFunction(function()
			-- upvalues: RenderResult3 (copy)
			RenderResult3.CanvasPosition = Vector2.new(0, RenderResult3.AbsoluteCanvasSize.Y)
		end)
		Callback(function()
			-- upvalues: RenderResult3 (copy), ExpectFunction (upval), ListItemsOfModuleResult (copy), Count (copy)
			RenderResult3.CanvasPosition = Vector2.new(0, RenderResult3.AbsoluteCanvasSize.Y)
			ExpectFunction(#ListItemsOfModuleResult(false)).toBeGreaterThan(Count)
		end)
	end, 30000)
	ItFunction("reveals two grid rows per show more, ends with the last and focuses the previous item", function()
		-- upvalues: render (upval), ListItemsOfModule (upval), ExpectFunction (upval), ActFunction (upval)
		local ListItemsOfModuleResult = ListItemsOfModule(render().viewModel)
		
		local function gridRows()
			-- upvalues: ListItemsOfModuleResult (copy)
			local List = {}
			
			for _, value in ListItemsOfModuleResult(false) do
				if string.sub(value.key, 1, 5) == "grid:" then
					table.insert(List, value)
				end
			end
			return List
		end
		
		local function _()
			-- upvalues: gridRows (copy)
			local GridRowsResult = gridRows()
			local GridRowsResultEntry = GridRowsResult[#GridRowsResult]
			
			return if GridRowsResultEntry == nil or GridRowsResultEntry.kind ~= "collectionGridShowMore" then nil else GridRowsResultEntry
		end
		
		local GridRowsResult = gridRows()
		local GridRowsResult1 = gridRows()
		local GridRowsResultEntry = GridRowsResult1[#GridRowsResult1]
		ExpectFunction(if GridRowsResultEntry == nil or GridRowsResultEntry.kind ~= "collectionGridShowMore" then nil else GridRowsResultEntry).never.toBeNil()
		local t = {}
		
		for _, value in GridRowsResult do
			t[value.key] = true
		end
		ActFunction(function()
			-- upvalues: gridRows (copy)
			local GridRowsResult = gridRows()
			local GridRowsResultEntry = GridRowsResult[#GridRowsResult];
			(if GridRowsResultEntry == nil or GridRowsResultEntry.kind ~= "collectionGridShowMore" then nil else GridRowsResultEntry).view.onRevealMore(true)
		end)
		local GridRowsResult2 = gridRows()
		ExpectFunction(#GridRowsResult2).toBe(#GridRowsResult + 2)
		local List = {}
		
		for _, value1 in GridRowsResult2 do
			if not t[value1.key] and value1.kind == "collectionGridBand" then
				table.insert(List, value1)
			end
		end
		ExpectFunction(#List).toBe(2)
		ExpectFunction(List[1].view.band.focusSlot).toBeNil()
		ExpectFunction(List[2].view.band.focusSlot).toBeNil()
		
		for _ = 1, 40 do
			local GridRowsResult3 = gridRows()
			local GridRowsResultEntry1 = GridRowsResult3[#GridRowsResult3]
			
			if (if GridRowsResultEntry1 == nil or GridRowsResultEntry1.kind ~= "collectionGridShowMore" then nil else GridRowsResultEntry1) == nil then break end
			ActFunction(function()
				-- upvalues: gridRows (copy)
				local GridRowsResult = gridRows()
				local GridRowsResultEntry = GridRowsResult[#GridRowsResult];
				(if GridRowsResultEntry == nil or GridRowsResultEntry.kind ~= "collectionGridShowMore" then nil else GridRowsResultEntry).view.onRevealMore(true)
			end)
		end
		local GridRowsResult4 = gridRows()
		local GridRowsResultEntry2 = GridRowsResult4[#GridRowsResult4]
		ExpectFunction(if GridRowsResultEntry2 == nil or GridRowsResultEntry2.kind ~= "collectionGridShowMore" then nil else GridRowsResultEntry2).toBeNil()
	end, 30000)
	ItFunction("centres a selected row in the visible clip below the chrome", function()
		-- upvalues: UserGameSettings (upval), List (upval), render (upval), CreateChromeLayoutStoreModule (upval), ExpectFunction (upval), ActFunction (upval), Callback (upval), GuiService (upval), DeliverSignalsModule (upval)
		local ReducedMotion = UserGameSettings.ReducedMotion
		UserGameSettings.ReducedMotion = true
		table.insert(List, function()
			-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
			UserGameSettings.ReducedMotion = ReducedMotion
		end)
		local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
		ChromeLayoutStoreModule.setHeight(56)
		ChromeLayoutStoreModule.setScrollAwayHeight(56)
		ChromeLayoutStoreModule.setLiveHeight(56)
		local _, RenderResult2, RenderResult3 = render(ChromeLayoutStoreModule)
		
		local function v103()
			-- upvalues: ExpectFunction (upval), RenderResult3 (copy)
			ExpectFunction(RenderResult3.CanvasPosition.Y).toBe(1000)
		end
		
		local Y = 1000
		ActFunction(function()
			-- upvalues: RenderResult3 (copy), Y (copy)
			RenderResult3.CanvasPosition = Vector2.new(0, Y)
		end)
		Callback(v103)
		local Frame = nil
		Callback(function()
			-- upvalues: RenderResult2 (copy), RenderResult3 (copy), Frame (ref)
			local QueryByTestIdResult = nil
			for i = 1, 60 do
				QueryByTestIdResult = RenderResult2.queryByTestId(`MockListPageRow_row-{i}`)
				
				if QueryByTestIdResult ~= nil and RenderResult3.AbsolutePosition.Y + 400 < QueryByTestIdResult.AbsolutePosition.Y then
					Frame = QueryByTestIdResult
					
					return
				end
			end
			error("no row in the lower half is drawn")
		end)
		Frame.Selectable = true
		local YDelta = RenderResult2.getByTestId("PageList").AbsolutePosition.Y - RenderResult3.AbsolutePosition.Y
		local Y1 = RenderResult3.CanvasPosition.Y
		local NewY = RenderResult3.AbsolutePosition.Y + YDelta + (RenderResult3.AbsoluteWindowSize.Y - YDelta) * 0.5
		local NewY1 = Frame.AbsolutePosition.Y + Frame.AbsoluteSize.Y * 0.5
		ActFunction(function()
			-- upvalues: GuiService (upval), Frame (ref)
			GuiService.SelectedCoreObject = Frame
		end)
		DeliverSignalsModule()
		ActFunction(function() end)
		ExpectFunction(RenderResult3.CanvasPosition.Y).toBeCloseTo(Y1 + NewY1 - NewY, 0)
	end, 30000)
end)