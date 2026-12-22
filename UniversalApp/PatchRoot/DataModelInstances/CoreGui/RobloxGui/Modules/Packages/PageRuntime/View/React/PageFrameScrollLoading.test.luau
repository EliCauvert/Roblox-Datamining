local Parent = script:FindFirstAncestor("PageRuntime").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local TestEntriesModule = require(Parent.Dev.AppShellDev.View.React.testEntries)
local FoundationModule = require(Parent.Foundation)
local CreateFocusFramesModule = require(Parent.AppShell.createFocusFrames)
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
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)
local Callback1 = TestEntriesModule(AfterEachFunction)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function Body()
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.Text, { Text = "body" })
end

local function countLoading(): number
	-- upvalues: ReactTestingLibraryModule (copy)
	local Count = 0
	
	for _, ChildName in { "LoadingHost", "Host" } do
		local Child = ReactTestingLibraryModule.document:FindFirstChild(ChildName, true)
		
		if Child and Child:FindFirstChild("Loading", true) then
			Count += 1
		end
	end
	return Count
end

local function mount()
	-- upvalues: Callback (copy), CreatePageFunction (copy), JsonAdapterModule (copy), SignalsModule (copy), CreateFocusFramesModule (copy), Callback1 (copy), CreateEntryViewModelModule (copy), TestFieldReadersModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), PageFrameModule (copy), Body (copy), ActFunction (copy)
	local CallbackResult = Callback()
	CallbackResult.respond(function()
		return { ok = true, status = 200, body = "{}", headers = {} }
	end)
	local HoldResult = CallbackResult.hold()
	local Page = CreatePageFunction({
		definition = table.freeze({
			name = "ScrollLoading",
			title = "Scroll loading",
			data = {
				request = {
					name = "ScrollLoading",
					method = "GET",
					base = "apis",
					path = "/scroll-loading/v1",
					encoding = "json"
				}
			}
		}),
		adapter = JsonAdapterModule
	})
	local Signal, Signal2 = SignalsModule.createSignal(false)
	local FocusFramesModule = CreateFocusFramesModule()
	local v1 = nil
	local CallbackResult1 = Callback1({
		createEntryViewModel = function(Entry, ShellContext)
			-- upvalues: CreateEntryViewModelModule (upval), Page (copy), TestFieldReadersModule (upval)
			return (CreateEntryViewModelModule({
				entry = Entry,
				shellContext = ShellContext,
				resource = Page,
				create = function()
					return { name = "ScrollLoading" }
				end,
				fieldReaders = TestFieldReadersModule
			}))
		end
	}, {
		focusFrames = FocusFramesModule,
		getLoadingHost = function()
			-- upvalues: v1 (ref)
			return v1
		end
	})
	FocusFramesModule.setShown(CallbackResult1.entry.key, Signal)
	ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		LoadingHost = TypedReactModule.createElement("Frame", {
			Size = UDim2.fromOffset(700, 500),
			ref = function(p1)
				-- upvalues: v1 (ref)
				v1 = p1
			end
		}),
		Host = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(700, 500) }, {
			Page = TypedReactModule.createElement(PageFrameModule, {
				title = "Scroll loading",
				entry = CallbackResult1.entry,
				resource = Page,
				body = Body,
				viewModel = CallbackResult1.viewModel,
				fieldReaders = TestFieldReadersModule
			})
		})
	}))
	
	return {
		show = function()
			-- upvalues: ActFunction (upval), Signal2 (copy)
			ActFunction(function()
				-- upvalues: Signal2 (upval)
				Signal2(true)
			end)
		end,
		advance = function(p1)
			-- upvalues: ActFunction (upval), CallbackResult (copy)
			ActFunction(function()
				-- upvalues: CallbackResult (upval), p1 (copy)
				CallbackResult.advance(p1)
			end)
		end,
		release = function()
			-- upvalues: ActFunction (upval), HoldResult (copy)
			ActFunction(function()
				-- upvalues: HoldResult (upval)
				HoldResult()
			end)
		end
	}
end

DescribeFunction("PageFrame Scroll page with a loading host while its data is out", function()
	-- upvalues: ItFunction (copy), mount (copy), ExpectFunction (copy), countLoading (copy)
	ItFunction("draws Loading once in the host before the entry shows, and once over the scroller after", function()
		-- upvalues: mount (upval), ExpectFunction (upval), countLoading (upval)
		local MountResult = mount()
		MountResult.advance(0.5)
		ExpectFunction((countLoading())).toBe(1)
		MountResult.show()
		ExpectFunction((countLoading())).toBe(1)
	end)
	ItFunction("draws nothing before the 500 ms wait, shown or not, then exactly one Loading", function()
		-- upvalues: mount (upval), ExpectFunction (upval), countLoading (upval)
		local MountResult = mount()
		MountResult.show()
		ExpectFunction((countLoading())).toBe(0)
		MountResult.advance(0.4)
		ExpectFunction((countLoading())).toBe(0)
		MountResult.advance(0.1)
		ExpectFunction((countLoading())).toBe(1)
	end)
	ItFunction("never draws Loading for data that lands within 150 ms", function()
		-- upvalues: mount (upval), ExpectFunction (upval), countLoading (upval)
		local MountResult = mount()
		MountResult.show()
		MountResult.advance(0.15)
		ExpectFunction((countLoading())).toBe(0)
		MountResult.release()
		ExpectFunction((countLoading())).toBe(0)
		MountResult.advance(1)
		ExpectFunction((countLoading())).toBe(0)
	end)
	ItFunction("never draws Loading for data that lands within 150 ms, entry not yet shown", function()
		-- upvalues: mount (upval), ExpectFunction (upval), countLoading (upval)
		local MountResult = mount()
		MountResult.advance(0.15)
		MountResult.release()
		MountResult.show()
		ExpectFunction((countLoading())).toBe(0)
	end)
end)