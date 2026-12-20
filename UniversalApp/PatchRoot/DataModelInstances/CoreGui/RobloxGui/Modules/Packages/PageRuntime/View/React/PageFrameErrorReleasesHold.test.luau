local Parent = script:FindFirstAncestor("PageRuntime").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local TestEntriesModule = require(Parent.Dev.AppShellDev.View.React.testEntries)
local FoundationModule = require(Parent.Foundation)
local CreateEntryViewModelModule = require(Parent.PageRuntime.createEntryViewModel)
local TestFieldReadersModule = require(Parent.Dev.PageRuntimeDev.testFieldReaders)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local PageFrameModule = require(Parent.PageRuntime.View.React.PageFrame)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local Callback2 = require(Parent.Dev.HostDev.createSettleWithAct)(ReactTestingLibraryModule.act)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ActFunction = ReactTestingLibraryModule.act
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local Callback1 = TestEntriesModule(AfterEachFunction)
ItFunction("SHOULD release the reveal hold and draw the error state when a List page's request times out", function()
	-- upvalues: v1 (copy), Callback (copy), CreatePageFunction (copy), JsonAdapterModule (copy), Callback1 (copy), CreateEntryViewModelModule (copy), TestFieldReadersModule (copy), SignalsModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), PageFrameModule (copy), ExpectFunction (copy), ActFunction (copy), Callback2 (copy)
	v1.install()
	local CallbackResult = Callback(nil, {
		localeTables = {
			["en-us"] = {
				["CommonUI.Messages.Response.PageError"] = "Test page error title"
			}
		}
	})
	CallbackResult.hold()
	local Page = CreatePageFunction({
		definition = table.freeze({
			name = "TimedOut",
			layout = { content = "list", composition = "none" },
			data = {
				request = {
					name = "TimedOut",
					method = "GET",
					base = "apis",
					path = "/timed-out/v1",
					encoding = "json"
				}
			}
		}),
		adapter = JsonAdapterModule
	})
	local Callback3 = nil
	local CallbackResult1 = Callback1({
		createEntryViewModel = function(Entry, ShellContext)
			-- upvalues: CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), Page (copy), SignalsModule (upval)
			return CreateEntryViewModelModule({
				fieldReaders = TestFieldReadersModule,
				entry = Entry,
				shellContext = ShellContext,
				resource = Page,
				create = function()
					-- upvalues: SignalsModule (upval)
					return {
						listItems = SignalsModule.createComputed(function()
							return {}
						end)
					}
				end
			})
		end
	}, {
		holdReveal = function(p1)
			-- upvalues: Callback3 (ref)
			Callback3 = p1
			
			return function()
				-- upvalues: Callback3 (upval)
				Callback3 = nil
			end
		end
	})
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Host = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(700, 500) }, {
			Page = TypedReactModule.createElement(PageFrameModule, {
				fieldReaders = TestFieldReadersModule,
				entry = CallbackResult1.entry,
				resource = Page,
				row = function()
					return nil
				end,
				viewModel = CallbackResult1.viewModel
			})
		})
	}))
	
	local function isReleased()
		-- upvalues: Callback3 (ref)
		return Callback3(false)
	end
	
	ExpectFunction(Page.uiStatus(false)).toBe("Loading")
	ExpectFunction(isReleased()).toBe(false)
	ActFunction(function()
		-- upvalues: CallbackResult (copy)
		CallbackResult.advance(29)
	end)
	ExpectFunction(Page.uiStatus(false)).toBe("Loading")
	ExpectFunction(isReleased()).toBe(false)
	ActFunction(function()
		-- upvalues: CallbackResult (copy)
		CallbackResult.advance(1)
	end)
	ExpectFunction(Page.uiStatus(false)).toBe("Error")
	Callback2(function()
		-- upvalues: ExpectFunction (upval), isReleased (copy), RenderResult (copy)
		ExpectFunction(isReleased()).toBe(true)
		ExpectFunction(RenderResult.getByText("Test page error title")).toBeDefined()
	end)
end)