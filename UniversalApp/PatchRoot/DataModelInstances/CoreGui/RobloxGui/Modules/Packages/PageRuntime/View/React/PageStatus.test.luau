local Parent = script:FindFirstAncestor("PageRuntime").Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local TestEntriesModule = require(Parent.Dev.AppShellDev.View.React.testEntries)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback1 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local FoundationModule = require(Parent.Foundation)
local CreateEntryViewModelModule = require(Parent.PageRuntime.createEntryViewModel)
local TestFieldReadersModule = require(Parent.Dev.PageRuntimeDev.testFieldReaders)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local PageFrameModule = require(Parent.PageRuntime.View.React.PageFrame)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)
local PageStatusModule = require(script.Parent.PageStatus)
local Callback2 = TestEntriesModule(AfterEachFunction)
local config = {
	["CommonUI.Messages.Response.PageError"] = "Test page error title",
	["Feature.Toast.NetworkingError.SomethingIsWrong"] = "Test page error body",
	["InGame.CommonUI.Button.Retry"] = "Test retry"
}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function _()
	-- upvalues: Callback (copy), config (copy)
	return Callback(nil, { localeTables = { ["en-us"] = config } })
end

local function render(ErrorSlot, Resource)
	-- upvalues: ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy)
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Slot = TypedReactModule.createElement(ErrorSlot, { resource = Resource })
	}))
end

DescribeFunction("PageStatus", function()
	-- upvalues: ItFunction (copy), Callback (copy), config (copy), Jest (copy), render (copy), PageStatusModule (copy), ExpectFunction (copy), Callback1 (copy), CreatePageFunction (copy), JsonAdapterModule (copy), Callback2 (copy), CreateEntryViewModelModule (copy), TestFieldReadersModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactTestingLibraryModule (copy), PageFrameModule (copy), WaitForLayoutModule (copy)
	ItFunction("SHOULD draw the error banner and retry the refresh with cause retry", function()
		-- upvalues: Callback (upval), config (upval), Jest (upval), render (upval), PageStatusModule (upval), ExpectFunction (upval), Callback1 (upval)
		local _ = Callback(nil, { localeTables = { ["en-us"] = config } })
		local FnResult = Jest.fn()
		local RenderResult = render(PageStatusModule.ErrorSlot, { refresh = FnResult })
		ExpectFunction(RenderResult.queryByText("Test page error title")).never.toBeNil()
		ExpectFunction(RenderResult.queryByText("Test page error body")).never.toBeNil()
		Callback1(RenderResult.getByText("Test retry"))
		ExpectFunction(FnResult).toHaveBeenCalledWith({ cause = "retry" })
	end)
	ItFunction("SHOULD draw the loading indicator without the frame's default text", function()
		-- upvalues: Callback (upval), config (upval), render (upval), PageStatusModule (upval), ExpectFunction (upval)
		local _ = Callback(nil, { localeTables = { ["en-us"] = config } })
		ExpectFunction(render(PageStatusModule.LoadingSlot, {}).queryByText("Loading")).toBeNil()
	end)
	ItFunction("SHOULD centre the loading indicator in the content column, and draw the content's first frame as its settled frame", function()
		-- upvalues: Callback (upval), CreatePageFunction (upval), JsonAdapterModule (upval), Callback2 (upval), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), TypedReactModule (upval), FoundationModule (upval), ReactTestingLibraryModule (upval), PageFrameModule (upval), PageStatusModule (upval), WaitForLayoutModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.respond(function()
			return { ok = true, status = 200, body = "{}", headers = {} }
		end)
		local HoldResult = CallbackResult.hold()
		local Page = CreatePageFunction({
			definition = table.freeze({
				name = "status",
				data = {
					request = {
						name = "status",
						method = "GET",
						base = "apis",
						path = "/status/v1",
						encoding = "json"
					}
				}
			}),
			adapter = JsonAdapterModule
		})
		local CallbackResult1 = Callback2({
			createEntryViewModel = function(Entry, ShellContext)
				-- upvalues: CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), Page (copy)
				return CreateEntryViewModelModule({
					fieldReaders = TestFieldReadersModule,
					entry = Entry,
					shellContext = ShellContext,
					resource = Page,
					create = function()
						return {}
					end
				})
			end
		})
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Viewport = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(800, 600) }, {
				Page = TypedReactModule.createElement(PageFrameModule, {
					fieldReaders = TestFieldReadersModule,
					entry = CallbackResult1.entry,
					resource = Page,
					body = function()
						-- upvalues: TypedReactModule (upval), FoundationModule (upval)
						return TypedReactModule.createElement(FoundationModule.View, { tag = "col size-full-0 auto-y", testId = "body" }, {
							Row = TypedReactModule.createElement(FoundationModule.Text, { Text = "First row", testId = "first-row" })
						})
					end,
					viewModel = CallbackResult1.viewModel,
					loadingSlot = PageStatusModule.LoadingSlot
				})
			})
		}))
		WaitForLayoutModule(ReactTestingLibraryModule.document)
		local Loading = ReactTestingLibraryModule.document:FindFirstChild("Loading", true)
		ExpectFunction(Loading).never.toBeNil()
		local PageStatusColumnByTestId = RenderResult.getByTestId("PageStatusColumn")
		ExpectFunction(PageStatusColumnByTestId.AbsoluteSize.Y).toBeGreaterThan(0)
		local NewAbsolutePosition = PageStatusColumnByTestId.AbsolutePosition + PageStatusColumnByTestId.AbsoluteSize / 2
		local NewAbsolutePosition1 = Loading.AbsolutePosition + Loading.AbsoluteSize / 2
		ExpectFunction(NewAbsolutePosition1.X).toBe(NewAbsolutePosition.X)
		ExpectFunction(NewAbsolutePosition1.Y).toBe(NewAbsolutePosition.Y)
		ReactTestingLibraryModule.act(HoldResult)
		WaitForLayoutModule(ReactTestingLibraryModule.document)
		local FirstRowByTestId = RenderResult.getByTestId("first-row")
		local AbsolutePosition = FirstRowByTestId.AbsolutePosition
		ExpectFunction(AbsolutePosition.Y).toBe(PageStatusColumnByTestId.AbsolutePosition.Y)
		WaitForLayoutModule(ReactTestingLibraryModule.document)
		ExpectFunction(FirstRowByTestId.AbsolutePosition).toBe(AbsolutePosition)
	end)
end)
DescribeFunction("PageFrame default status", function()
	-- upvalues: CreatePageFunction (copy), JsonAdapterModule (copy), Callback2 (copy), CreateEntryViewModelModule (copy), TestFieldReadersModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactTestingLibraryModule (copy), PageFrameModule (copy), ItFunction (copy), Callback (copy), config (copy), WaitForLayoutModule (copy), ExpectFunction (copy), Callback1 (copy)
	local function mountFailing(p1)
		-- upvalues: CreatePageFunction (upval), JsonAdapterModule (upval), Callback2 (upval), CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), TypedReactModule (upval), FoundationModule (upval), ReactTestingLibraryModule (upval), PageFrameModule (upval)
		local Count = 0
		p1.respond(function()
			-- upvalues: Count (ref)
			Count += 1
			
			return { ok = false, status = 500, body = "", headers = {} }
		end)
		local Page = CreatePageFunction({
			definition = table.freeze({
				name = "defaultStatus",
				data = {
					request = {
						name = "defaultStatus",
						method = "GET",
						base = "apis",
						path = "/default-status/v1",
						encoding = "json"
					}
				}
			}),
			adapter = JsonAdapterModule
		})
		local CallbackResult = Callback2({
			createEntryViewModel = function(Entry, ShellContext)
				-- upvalues: CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), Page (copy)
				return CreateEntryViewModelModule({
					fieldReaders = TestFieldReadersModule,
					entry = Entry,
					shellContext = ShellContext,
					resource = Page,
					create = function()
						return {}
					end
				})
			end
		})
		
		return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Viewport = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(800, 600) }, {
				Page = TypedReactModule.createElement(PageFrameModule, {
					fieldReaders = TestFieldReadersModule,
					entry = CallbackResult.entry,
					resource = Page,
					body = function()
						-- upvalues: TypedReactModule (upval), FoundationModule (upval)
						return TypedReactModule.createElement(FoundationModule.Text, { Text = "Body" })
					end,
					viewModel = CallbackResult.viewModel
				})
			})
		})), function()
			-- upvalues: Count (ref)
			return Count
		end
	end
	
	ItFunction("SHOULD draw the localized loading indicator and, on failure, the localized error with a working retry", function()
		-- upvalues: Callback (upval), config (upval), mountFailing (copy), WaitForLayoutModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), Callback1 (upval)
		local CallbackResult = Callback(nil, { localeTables = { ["en-us"] = config } })
		local HoldResult = CallbackResult.hold()
		local MountFailingResult, MountFailingResult2 = mountFailing(CallbackResult)
		WaitForLayoutModule(ReactTestingLibraryModule.document)
		ExpectFunction(ReactTestingLibraryModule.document:FindFirstChild("Loading", true)).never.toBeNil()
		ExpectFunction(MountFailingResult.queryByText("Loading")).toBeNil()
		ReactTestingLibraryModule.act(HoldResult)
		WaitForLayoutModule(ReactTestingLibraryModule.document)
		ExpectFunction(MountFailingResult.queryByText("Test page error title")).never.toBeNil()
		ExpectFunction(MountFailingResult.queryByText("Something went wrong")).toBeNil()
		ExpectFunction(MountFailingResult2()).toBe(1)
		Callback1(MountFailingResult.getByText("Test retry"))
		ExpectFunction(MountFailingResult2()).toBe(2)
	end)
end)
DescribeFunction("PageStatus budget", function()
	-- upvalues: ItFunction (copy), Callback (copy), config (copy), SignalsReactModule (copy), render (copy), PageStatusModule (copy), Jest (copy), ExpectFunction (copy)
	ItFunction("SHOULD read at most 1 signal for the error state's texts", function()
		-- upvalues: Callback (upval), config (upval), SignalsReactModule (upval), render (upval), PageStatusModule (upval), Jest (upval), ExpectFunction (upval)
		local Count = Callback(nil, { localeTables = { ["en-us"] = config } })
		Count = 0
		local UseSignalStateFunction = SignalsReactModule.useSignalState
		
		function SignalsReactModule.useSignalState(...)
			-- upvalues: Count (ref), UseSignalStateFunction (copy)
			Count += 1
			
			return UseSignalStateFunction(...)
		end
		
		local Success, Result = pcall(render, PageStatusModule.ErrorSlot, { refresh = Jest.fn() })
		SignalsReactModule.useSignalState = UseSignalStateFunction
		assert(Success, Result)
		ExpectFunction(Count).toBeGreaterThan(0)
		ExpectFunction(Count).toBeLessThanOrEqual(1)
	end)
end)