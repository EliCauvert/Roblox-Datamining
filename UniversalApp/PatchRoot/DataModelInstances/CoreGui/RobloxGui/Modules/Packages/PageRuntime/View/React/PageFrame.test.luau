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

local function createViewModel(p1)
	-- upvalues: SignalsModule (copy)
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
	-- upvalues: TypedReactModule (copy), PageFrameModule (copy), Body (copy), TestFieldReadersModule (copy), Replacement (copy), SignalsModule (copy)
	return TypedReactModule.createElement(PageFrameModule, {
		title = "Greeting",
		entry = p1.entry,
		resource = p1.resource,
		body = Body,
		viewModel = p1.viewModel,
		fieldReaders = TestFieldReadersModule,
		bodyReplacement = Replacement,
		replacesBody = SignalsModule.createComputed(function(p2): boolean
			-- upvalues: p1 (copy)
			return p1.viewModel.message(p2) == "swap"
		end)
	})
end

local function _(Body)
	return { ok = true, status = 200, body = Body, headers = {} }
end

local function render(PageWithEmpty)
	-- upvalues: JsonAdapterModule (copy), CreatePageFunction (copy), Frozen (copy), Callback (copy), CreateEntryViewModelModule (copy), createViewModel (copy), TestFieldReadersModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), Page (copy)
	local Page1 = CreatePageFunction({
		definition = Frozen,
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
		Page = TypedReactModule.createElement(PageWithEmpty or Page, {
			entry = CallbackResult.entry,
			resource = Page1,
			viewModel = CallbackResult.viewModel
		})
	})), Page1, CallbackResult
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
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), ItFunction (copy), Callback1 (copy), render (copy), PageWithReplacement (copy), ExpectFunction (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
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