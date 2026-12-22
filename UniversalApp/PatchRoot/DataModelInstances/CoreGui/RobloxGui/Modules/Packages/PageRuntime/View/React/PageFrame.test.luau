local Parent = script:FindFirstAncestor("PageRuntime").Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local TestEntriesModule = require(Parent.Dev.AppShellDev.View.React.testEntries)
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateEntryViewModelModule = require(Parent.PageRuntime.createEntryViewModel)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local PageFrameModule = require(Parent.PageRuntime.View.React.PageFrame)
local TestFieldReadersModule = require(Parent.Dev.PageRuntimeDev.testFieldReaders)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = TestEntriesModule(AfterEachFunction)
local Callback1 = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local ActFunction = ReactTestingLibraryModule.act
local Frozen = table.freeze({
	name = "greeting",
	title = "Greeting",
	data = {
		request = {
			name = "greeting",
			method = "GET",
			base = "apis",
			path = "/greeting/v1",
			encoding = "json"
		}
	}
})
local Flag = false

local function createViewModel(p1)
	-- upvalues: SignalsModule (copy), Flag (ref)
	return {
		message = SignalsModule.createComputed(function(p2)
			-- upvalues: p1 (copy)
			local DataResult = p1.data(p2)
			
			return if DataResult then DataResult.message else nil
		end),
		isEmpty = SignalsModule.createComputed(function(p2): boolean
			-- upvalues: p1 (copy)
			local DataResult = p1.data(p2)
			
			return DataResult ~= nil and DataResult.message == ""
		end),
		replacesBody = SignalsModule.createComputed(function(p2)
			-- upvalues: p1 (copy), Flag (upval)
			local DataResult = p1.data(p2)
			
			return Flag or DataResult ~= nil and DataResult.message == "swap"
		end)
	}
end

local function Body(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.Text, {
		Text = UseViewModelModule(p1.viewModel)(p1.viewModel.message)
	})
end

local function Page(p1)
	-- upvalues: TypedReactModule (copy), PageFrameModule (copy), Body (copy), TestFieldReadersModule (copy)
	return TypedReactModule.createElement(PageFrameModule, {
		title = "Greeting",
		entry = p1.entry,
		resource = p1.resource,
		body = Body,
		viewModel = p1.viewModel,
		fieldReaders = TestFieldReadersModule
	})
end

local function EmptySlot(_)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.Text, { Text = "Nothing to greet", testId = "EmptyContent" })
end

local function PageWithEmpty(p1)
	-- upvalues: TypedReactModule (copy), PageFrameModule (copy), Body (copy), TestFieldReadersModule (copy), EmptySlot (copy)
	return TypedReactModule.createElement(PageFrameModule, {
		title = "Greeting",
		entry = p1.entry,
		resource = p1.resource,
		body = Body,
		viewModel = p1.viewModel,
		fieldReaders = TestFieldReadersModule,
		emptySlot = EmptySlot,
		isEmpty = p1.viewModel.isEmpty
	})
end

local function Replacement(_)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.Text, { Text = "Replacement", testId = "BodyReplacement" })
end

local function PageWithReplacement(p1)
	-- upvalues: TypedReactModule (copy), PageFrameModule (copy), Body (copy), TestFieldReadersModule (copy), Replacement (copy)
	return TypedReactModule.createElement(PageFrameModule, {
		title = "Greeting",
		entry = p1.entry,
		resource = p1.resource,
		body = Body,
		viewModel = p1.viewModel,
		fieldReaders = TestFieldReadersModule,
		bodyReplacement = Replacement
	})
end

local function PageWithEmptyAndReplacement(p1)
	-- upvalues: TypedReactModule (copy), PageFrameModule (copy), Body (copy), TestFieldReadersModule (copy), EmptySlot (copy), Replacement (copy)
	return TypedReactModule.createElement(PageFrameModule, {
		title = "Greeting",
		entry = p1.entry,
		resource = p1.resource,
		body = Body,
		viewModel = p1.viewModel,
		fieldReaders = TestFieldReadersModule,
		emptySlot = EmptySlot,
		isEmpty = p1.viewModel.isEmpty,
		bodyReplacement = Replacement
	})
end

local function _(Body)
	return { ok = true, status = 200, body = Body, headers = {} }
end

local function render(PageWithReplacement, Frozen1)
	-- upvalues: JsonAdapterModule (copy), CreatePageFunction (copy), Frozen (copy), Callback (copy), CreateEntryViewModelModule (copy), createViewModel (copy), TestFieldReadersModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), Page (copy)
	local Page1 = CreatePageFunction({
		definition = Frozen1 or Frozen,
		adapter = {
			encoding = JsonAdapterModule.encoding,
			decode = JsonAdapterModule.decode,
			apply = JsonAdapterModule.apply,
			nextPage = function(_, _)
				return {
					payload = { url = "https://apis.roblox.com/greeting/v1?cursor=2" }
				}
			end
		}
	})
	local CallbackResult = Callback({
		createEntryViewModel = function(Entry, ShellContext)
			-- upvalues: CreateEntryViewModelModule (upval), Page1 (copy), createViewModel (upval), TestFieldReadersModule (upval)
			return (CreateEntryViewModelModule({
				entry = Entry,
				shellContext = ShellContext,
				resource = Page1,
				create = createViewModel,
				fieldReaders = TestFieldReadersModule
			}))
		end
	})
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Page = TypedReactModule.createElement(PageWithReplacement or Page, {
			entry = CallbackResult.entry,
			resource = Page1,
			viewModel = CallbackResult.viewModel
		})
	})), Page1, CallbackResult
end

local _ = function(p1, p2)
	-- upvalues: Flag (ref), render (copy)
	Flag = true
	
	return render(p1, p2)
end

DescribeFunction("PageFrame", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), ItFunction (copy), Callback1 (copy), render (copy), ExpectFunction (copy), ActFunction (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("draws a spinner below the body while a next page loads, and keeps the body when it fails", function()
		-- upvalues: Callback1 (upval), render (upval), ExpectFunction (upval), ActFunction (upval)
		local CallbackResult = Callback1()
		CallbackResult.respond(function()
			return {
				ok = true,
				status = 200,
				body = "{\"message\":\"hello\"}",
				headers = {}
			}
		end)
		local RenderResult, RenderResult2 = render()
		local HelloByText = RenderResult.getByText("hello")
		local AbsolutePosition = HelloByText.AbsolutePosition
		ExpectFunction(RenderResult.queryByTestId("PageLoadingMore")).toBeNil()
		CallbackResult.respond(function()
			return { ok = false, status = 500, body = "", headers = {} }
		end)
		local HoldResult = CallbackResult.hold()
		ActFunction(function()
			-- upvalues: RenderResult2 (copy)
			RenderResult2.loadMore()
		end)
		ExpectFunction(HelloByText.AbsolutePosition.Y + HelloByText.AbsoluteSize.Y <= RenderResult.getByTestId("PageLoadingMore").AbsolutePosition.Y).toBe(true)
		ExpectFunction(HelloByText.AbsolutePosition).toEqual(AbsolutePosition)
		ActFunction(function()
			-- upvalues: HoldResult (copy)
			HoldResult()
		end)
		ExpectFunction(RenderResult.queryByTestId("PageLoadingMore")).toBeNil()
		ExpectFunction(RenderResult.getByText("hello")).toBeDefined()
	end)
	ItFunction("reloads for the new account after the user changes", function()
		-- upvalues: Callback1 (upval), render (upval), ExpectFunction (upval), ActFunction (upval)
		local CallbackResult = Callback1()
		CallbackResult.respond(function()
			return {
				ok = true,
				status = 200,
				body = "{\"message\":\"user 1\"}",
				headers = {}
			}
		end)
		local RenderResult = render()
		ExpectFunction(RenderResult.getByText("user 1")).toBeDefined()
		CallbackResult.respond(function()
			return {
				ok = true,
				status = 200,
				body = "{\"message\":\"user 2\"}",
				headers = {}
			}
		end)
		ActFunction(function()
			-- upvalues: CallbackResult (copy)
			CallbackResult.set.userId(2)
		end)
		ExpectFunction(RenderResult.getByText("user 2")).toBeDefined()
	end)
end)
DescribeFunction("PageFrame empty content", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), ItFunction (copy), Callback1 (copy), render (copy), PageWithEmpty (copy), ExpectFunction (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("draws the empty content, centred in the column, in the Body's place on the Resolved frame", function()
		-- upvalues: Callback1 (upval), render (upval), PageWithEmpty (upval), ExpectFunction (upval)
		Callback1().respond(function()
			return {
				ok = true,
				status = 200,
				body = "{\"message\":\"\"}",
				headers = {}
			}
		end)
		local RenderResult = render(PageWithEmpty)
		ExpectFunction(RenderResult.queryByTestId("EmptyContent")).never.toBeNil()
		ExpectFunction(RenderResult.queryByTestId("PageBody")).toBeNil()
		ExpectFunction(RenderResult.queryByTestId("PageStatusColumn")).never.toBeNil()
	end)
	ItFunction("draws the Body when the ViewModel says the page is not empty", function()
		-- upvalues: Callback1 (upval), render (upval), PageWithEmpty (upval), ExpectFunction (upval)
		Callback1().respond(function()
			return {
				ok = true,
				status = 200,
				body = "{\"message\":\"hello\"}",
				headers = {}
			}
		end)
		local RenderResult = render(PageWithEmpty)
		ExpectFunction(RenderResult.getByText("hello")).toBeDefined()
		ExpectFunction(RenderResult.queryByTestId("EmptyContent")).toBeNil()
	end)
end)
DescribeFunction("PageFrame body replacement", function()
	-- upvalues: AfterEachFunction (copy), Flag (ref), ReactTestingLibraryModule (copy), ItFunction (copy), Callback1 (copy), render (copy), PageWithReplacement (copy), ExpectFunction (copy), ActFunction (copy), Frozen (copy), PageWithEmptyAndReplacement (copy)
	AfterEachFunction(function()
		-- upvalues: Flag (upval), ReactTestingLibraryModule (upval)
		Flag = false
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("draws the replacement, not the Body, on the Resolved frame while the ViewModel says it replaces the body", function()
		-- upvalues: Callback1 (upval), render (upval), PageWithReplacement (upval), ExpectFunction (upval)
		Callback1().respond(function()
			return {
				ok = true,
				status = 200,
				body = "{\"message\":\"swap\"}",
				headers = {}
			}
		end)
		local RenderResult = render(PageWithReplacement)
		ExpectFunction(RenderResult.queryByTestId("BodyReplacement")).never.toBeNil()
		ExpectFunction(RenderResult.queryByText("swap")).toBeNil()
	end)
	ItFunction("draws the replacement while the page is Loading, and while it is in Error", function()
		-- upvalues: Callback1 (upval), PageWithReplacement (upval), Flag (upval), render (upval), ExpectFunction (upval), ActFunction (upval), ReactTestingLibraryModule (upval)
		local CallbackResult = Callback1()
		CallbackResult.respond(function()
			return {
				ok = true,
				status = 200,
				body = "{\"message\":\"hello\"}",
				headers = {}
			}
		end)
		local HoldResult = CallbackResult.hold()
		Flag = true
		local RenderResult = render(PageWithReplacement, nil)
		ExpectFunction(RenderResult.queryByTestId("BodyReplacement")).never.toBeNil()
		ActFunction(function()
			-- upvalues: HoldResult (copy)
			HoldResult()
		end)
		ExpectFunction(RenderResult.queryByTestId("BodyReplacement")).never.toBeNil()
		ReactTestingLibraryModule.cleanup()
		CallbackResult.respond(function()
			return { ok = false, status = 500, body = "", headers = {} }
		end)
		Flag = true
		ExpectFunction(render(PageWithReplacement, nil).queryByTestId("BodyReplacement")).never.toBeNil()
	end)
	ItFunction("draws the replacement over the page's whole region: the declared padding does not frame it", function()
		-- upvalues: Callback1 (upval), Frozen (upval), PageWithReplacement (upval), Flag (upval), render (upval), ExpectFunction (upval)
		Callback1().respond(function()
			return {
				ok = true,
				status = 200,
				body = "{\"message\":\"hello\"}",
				headers = {}
			}
		end)
		local Copy = table.clone(Frozen)
		Copy.layout = { padding = { top = 24, bottom = 38 } }
		Flag = true
		local RenderResult = render(PageWithReplacement, (table.freeze(Copy)))
		local BodyReplacementByTestId = RenderResult.getByTestId("BodyReplacement")
		local PageCanvasByTestId = RenderResult.getByTestId("PageCanvas")
		ExpectFunction(BodyReplacementByTestId.AbsolutePosition.Y).toBe(PageCanvasByTestId.AbsolutePosition.Y)
		ExpectFunction(PageCanvasByTestId.AbsoluteSize.Y).toBe(BodyReplacementByTestId.AbsoluteSize.Y)
	end)
	ItFunction("keeps a List page's empty slot: a List page never draws the replacement", function()
		-- upvalues: Callback1 (upval), Frozen (upval), PageWithEmptyAndReplacement (upval), Flag (upval), render (upval), ExpectFunction (upval)
		Callback1().respond(function()
			return {
				ok = true,
				status = 200,
				body = "{\"message\":\"\"}",
				headers = {}
			}
		end)
		local Copy = table.clone(Frozen)
		Copy.layout = { content = "list" }
		Flag = true
		local RenderResult = render(PageWithEmptyAndReplacement, (table.freeze(Copy)))
		ExpectFunction(RenderResult.queryByTestId("EmptyContent")).never.toBeNil()
		ExpectFunction(RenderResult.queryByTestId("BodyReplacement")).toBeNil()
	end)
	ItFunction("draws the Body when the ViewModel does not replace it", function()
		-- upvalues: Callback1 (upval), render (upval), PageWithReplacement (upval), ExpectFunction (upval)
		Callback1().respond(function()
			return {
				ok = true,
				status = 200,
				body = "{\"message\":\"hello\"}",
				headers = {}
			}
		end)
		local RenderResult = render(PageWithReplacement)
		ExpectFunction(RenderResult.getByText("hello")).toBeDefined()
		ExpectFunction(RenderResult.queryByTestId("BodyReplacement")).toBeNil()
	end)
	ItFunction("draws the replacement, not the empty content, on an empty Scroll page while the replacement stands", function()
		-- upvalues: Callback1 (upval), PageWithEmptyAndReplacement (upval), Flag (upval), render (upval), ExpectFunction (upval)
		Callback1().respond(function()
			return {
				ok = true,
				status = 200,
				body = "{\"message\":\"\"}",
				headers = {}
			}
		end)
		Flag = true
		local RenderResult = render(PageWithEmptyAndReplacement, nil)
		ExpectFunction(RenderResult.queryByTestId("BodyReplacement")).never.toBeNil()
		ExpectFunction(RenderResult.queryByTestId("EmptyContent")).toBeNil()
	end)
	ItFunction("keeps one replacement instance from Loading to Resolved", function()
		-- upvalues: Callback1 (upval), PageWithReplacement (upval), Flag (upval), render (upval), ActFunction (upval), ExpectFunction (upval)
		local CallbackResult = Callback1()
		CallbackResult.respond(function()
			return {
				ok = true,
				status = 200,
				body = "{\"message\":\"hello\"}",
				headers = {}
			}
		end)
		local HoldResult = CallbackResult.hold()
		Flag = true
		local RenderResult = render(PageWithReplacement, nil)
		local BodyReplacementByTestId = RenderResult.getByTestId("BodyReplacement")
		ActFunction(function()
			-- upvalues: HoldResult (copy)
			HoldResult()
		end)
		ExpectFunction(RenderResult.getByTestId("BodyReplacement")).toBe(BodyReplacementByTestId)
	end)
	ItFunction("draws no loading host or status overlay while the replacement shows", function()
		-- upvalues: Callback1 (upval), PageWithReplacement (upval), Flag (upval), render (upval), ExpectFunction (upval), ActFunction (upval)
		local CallbackResult = Callback1()
		CallbackResult.respond(function()
			return {
				ok = true,
				status = 200,
				body = "{\"message\":\"hello\"}",
				headers = {}
			}
		end)
		local HoldResult = CallbackResult.hold()
		Flag = true
		local RenderResult = render(PageWithReplacement, nil)
		ExpectFunction(RenderResult.queryByTestId("PageStatusColumn")).toBeNil()
		ExpectFunction(RenderResult.queryByTestId("PageStatus")).toBeNil()
		ActFunction(function()
			-- upvalues: HoldResult (copy)
			HoldResult()
		end)
		ExpectFunction(RenderResult.queryByTestId("PageStatusColumn")).toBeNil()
	end)
	ItFunction("reports its status to the Spotlight panel as Resolved while the replacement shows, though the data is in flight", function()
		-- upvalues: Callback1 (upval), PageWithReplacement (upval), Flag (upval), render (upval), ExpectFunction (upval)
		local CallbackResult = Callback1()
		CallbackResult.respond(function()
			return {
				ok = true,
				status = 200,
				body = "{\"message\":\"hello\"}",
				headers = {}
			}
		end)
		CallbackResult.hold()
		Flag = true
		local _, RenderResult2, RenderResult3 = render(PageWithReplacement, nil)
		ExpectFunction(RenderResult2.uiStatus(false)).toBe("Loading")
		ExpectFunction(RenderResult3.scrollSource().getLoadStatus(false)).toBe("Resolved")
	end)
	ItFunction("reports the page's own status to the Spotlight panel while no replacement shows", function()
		-- upvalues: Callback1 (upval), render (upval), PageWithReplacement (upval), ExpectFunction (upval)
		local CallbackResult = Callback1()
		CallbackResult.respond(function()
			return {
				ok = true,
				status = 200,
				body = "{\"message\":\"hello\"}",
				headers = {}
			}
		end)
		CallbackResult.hold()
		local _, _, RenderResult3 = render(PageWithReplacement)
		ExpectFunction(RenderResult3.scrollSource().getLoadStatus(false)).toBe("Loading")
	end)
end)
DescribeFunction("PageFrame re-entry timer cost", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), ItFunction (copy), Callback1 (copy), SignalsReactModule (copy), render (copy), ExpectFunction (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("SHOULD hold no subscription to the page timer", function()
		-- upvalues: Callback1 (upval), SignalsReactModule (upval), render (upval), ExpectFunction (upval)
		Callback1()
		local UseSignalStateFunction = SignalsReactModule.useSignalState
		local List = {}
		
		function SignalsReactModule.useSignalState(p1, ...)
			-- upvalues: List (copy), UseSignalStateFunction (copy)
			table.insert(List, p1)
			
			return UseSignalStateFunction(p1, ...)
		end
		
		local Success, Result = pcall(function()
			-- upvalues: render (upval), ExpectFunction (upval), List (copy)
			local _, RenderResult2, RenderResult3 = render()
			ExpectFunction(table.find(List, (RenderResult2.pageTimerOf(RenderResult3.entry.key)))).toBeNil()
		end)
		SignalsReactModule.useSignalState = UseSignalStateFunction
		
		if not Success then
			error(Result, 0)
		end
		ExpectFunction(#List).toBeGreaterThan(0)
	end)
end)