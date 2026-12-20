local Parent = script:FindFirstAncestor("PageRuntime").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local CreateStepFrameModule = require(Parent.Dev.HostDev.createStepFrame)
local StepFramesModule = require(Parent.Dev.HostDev.stepFrames)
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
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ActFunction = ReactTestingLibraryModule.act
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback2 = CreateStepFrameModule(ActFunction)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)
local Callback1 = TestEntriesModule(AfterEachFunction)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function mount(p1)
	-- upvalues: v1 (copy), Callback (copy), CreatePageFunction (copy), JsonAdapterModule (copy), Callback1 (copy), CreateEntryViewModelModule (copy), TestFieldReadersModule (copy), SignalsModule (copy), TypedReactModule (copy), PageFrameModule (copy), ReactTestingLibraryModule (copy), FoundationModule (copy), ActFunction (copy)
	v1.install()
	local CallbackResult = Callback()
	CallbackResult.respond(function()
		return { ok = true, status = 200, body = "{}", headers = {} }
	end)
	local HoldResult = CallbackResult.hold()
	local Page = CreatePageFunction({
		definition = table.freeze({
			name = "LoadingList",
			layout = { content = "list", composition = "none" },
			data = {
				request = {
					name = "LoadingList",
					method = "GET",
					base = "apis",
					path = "/loading-list/v1",
					encoding = "json"
				}
			}
		}),
		adapter = JsonAdapterModule
	})
	local t = {}
	
	for i = 1, p1 do
		t[i] = { estimatedHeight = 40, key = `item{i}` }
	end
	local Callback2 = nil
	local v2 = nil
	local CallbackResult1 = Callback1({
		createEntryViewModel = function(Entry, ShellContext)
			-- upvalues: CreateEntryViewModelModule (upval), TestFieldReadersModule (upval), Page (copy), SignalsModule (upval), t (copy)
			return CreateEntryViewModelModule({
				fieldReaders = TestFieldReadersModule,
				entry = Entry,
				shellContext = ShellContext,
				resource = Page,
				create = function()
					-- upvalues: SignalsModule (upval), t (upval)
					return {
						listItems = SignalsModule.createComputed(function()
							-- upvalues: t (upval)
							return t
						end)
					}
				end
			})
		end
	}, {
		getLoadingHost = function()
			-- upvalues: v2 (ref)
			return v2
		end,
		holdReveal = function(p2)
			-- upvalues: Callback2 (ref)
			Callback2 = p2
			
			return function()
				-- upvalues: Callback2 (upval)
				Callback2 = nil
			end
		end
	})
	ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		LoadingHost = TypedReactModule.createElement("Frame", {
			Size = UDim2.fromOffset(700, 500),
			ref = function(p2)
				-- upvalues: v2 (ref)
				v2 = p2
			end
		}),
		Host = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(700, 500) }, {
			Page = TypedReactModule.createElement(PageFrameModule, {
				fieldReaders = TestFieldReadersModule,
				entry = CallbackResult1.entry,
				resource = Page,
				row = function(p2)
					-- upvalues: TypedReactModule (upval)
					return TypedReactModule.createElement("TextLabel", { Text = p2.item.key, Size = UDim2.new(1, 0, 0, 60) })
				end,
				viewModel = CallbackResult1.viewModel
			})
		})
	}))
	
	return {
		isReleased = function()
			-- upvalues: Callback2 (ref)
			return Callback2(false)
		end,
		land = function()
			-- upvalues: ActFunction (upval), HoldResult (copy)
			ActFunction(function()
				-- upvalues: HoldResult (upval)
				HoldResult()
			end)
		end,
		advance = function(p2)
			-- upvalues: ActFunction (upval), CallbackResult (copy)
			ActFunction(function()
				-- upvalues: CallbackResult (upval), p2 (copy)
				CallbackResult.advance(p2)
			end)
		end,
		hasLoadingIndicator = function(): boolean
			-- upvalues: ReactTestingLibraryModule (upval)
			return ReactTestingLibraryModule.document:FindFirstChild("Loading", true) ~= nil
		end
	}
end

local function _(p2)
	-- upvalues: StepFramesModule (copy), Callback2 (copy)
	StepFramesModule(p2, "the page's frames", { step = Callback2 })
end

DescribeFunction("PageFrame List page with no loading slot while its data is out", function()
	-- upvalues: ItFunction (copy), mount (copy), StepFramesModule (copy), Callback2 (copy), ExpectFunction (copy)
	ItFunction("never releases the reveal hold on a loading row, then releases once its rows measure", function()
		-- upvalues: mount (upval), StepFramesModule (upval), Callback2 (upval), ExpectFunction (upval)
		local MountResult = mount(5)
		StepFramesModule(30, "the hold stays on the loading row", {
			step = Callback2,
			eachFrame = function()
				-- upvalues: ExpectFunction (upval), MountResult (copy)
				ExpectFunction(MountResult.isReleased()).toBe(false)
			end
		})
		MountResult.land()
		StepFramesModule(30, "the page's frames", { step = Callback2 })
		ExpectFunction(MountResult.isReleased()).toBe(true)
	end, 60000)
	ItFunction("releases the hold on an error row", function()
		-- upvalues: mount (upval), StepFramesModule (upval), Callback2 (upval), ExpectFunction (upval)
		local MountResult = mount(5)
		StepFramesModule(30, "the page's frames", { step = Callback2 })
		ExpectFunction(MountResult.isReleased()).toBe(false)
		MountResult.advance(30)
		StepFramesModule(30, "the page's frames", { step = Callback2 })
		ExpectFunction(MountResult.isReleased()).toBe(true)
	end, 60000)
	ItFunction("releases the hold on an empty List", function()
		-- upvalues: mount (upval), StepFramesModule (upval), Callback2 (upval), ExpectFunction (upval)
		local MountResult = mount(0)
		StepFramesModule(30, "the page's frames", { step = Callback2 })
		ExpectFunction(MountResult.isReleased()).toBe(false)
		MountResult.land()
		StepFramesModule(30, "the page's frames", { step = Callback2 })
		ExpectFunction(MountResult.isReleased()).toBe(true)
	end, 60000)
	ItFunction("draws the default Loading indicator in the loading host 500 ms after the wait starts", function()
		-- upvalues: mount (upval), StepFramesModule (upval), Callback2 (upval), ExpectFunction (upval)
		local MountResult = mount(5)
		StepFramesModule(10, "the page's frames", { step = Callback2 })
		ExpectFunction(MountResult.hasLoadingIndicator()).toBe(false)
		MountResult.advance(0.5)
		Callback2()
		ExpectFunction(MountResult.hasLoadingIndicator()).toBe(true)
	end, 60000)
end)