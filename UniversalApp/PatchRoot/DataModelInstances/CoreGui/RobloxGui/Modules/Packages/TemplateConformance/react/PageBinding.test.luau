local Parent = script:FindFirstAncestor("TemplateConformance").Parent
local BindingCasesModule = require(script.Parent.Parent.BindingCases)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TestEntriesModule = require(Parent.Dev.AppShellDev.View.React.testEntries)
local CreateEntryViewModelModule = require(Parent.PageRuntime.createEntryViewModel)
local TestFieldReadersModule = require(Parent.Dev.PageRuntimeDev.testFieldReaders)
local PageFrameModule = require(Parent.PageRuntime.View.React.PageFrame)
local UseDefaultFocusRefModule = require(Parent.PageRuntime.View.React.useDefaultFocusRef)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local Expect = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback1 = TestEntriesModule(AfterEachFunction)
local Callback2 = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function Body(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local ViewModel = p1.viewModel
	
	return TypedReactModule.createElement(TypedReactModule.Fragment, nil, TypedReactModule.createElement(FoundationModule.Text, { Text = "Test body" }), TypedReactModule.createElement(FoundationModule.Text, { Text = UseViewModelModule(ViewModel)(ViewModel.message) }))
end

local config = {
	render = function(Resource, p1)
		-- upvalues: Callback1 (copy), CreateEntryViewModelModule (copy), TestFieldReadersModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), PageFrameModule (copy), Body (copy), Callback (copy)
		local CallbackResult = Callback1({
			createEntryViewModel = function(Entry, ShellContext)
				-- upvalues: CreateEntryViewModelModule (upval), Resource (copy), p1 (copy), TestFieldReadersModule (upval)
				return (CreateEntryViewModelModule({
					entry = Entry,
					shellContext = ShellContext,
					resource = Resource,
					create = function()
						-- upvalues: p1 (upval)
						return p1
					end,
					fieldReaders = TestFieldReadersModule
				}))
			end
		})
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Page = TypedReactModule.createElement(PageFrameModule, {
				title = "Conformance",
				entry = CallbackResult.entry,
				resource = Resource,
				body = Body,
				viewModel = CallbackResult.viewModel,
				fieldReaders = TestFieldReadersModule
			})
		}))
		
		return {
			hasText = function(p2): boolean
				-- upvalues: RenderResult (copy)
				return RenderResult.queryByText(p2) ~= nil
			end,
			hasTestId = function(p2): boolean
				-- upvalues: RenderResult (copy)
				return RenderResult.queryByTestId(p2) ~= nil
			end,
			click = function(p2)
				-- upvalues: Callback (upval), RenderResult (copy)
				Callback(RenderResult.getByText(p2))
			end,
			act = function(p2)
				-- upvalues: ReactTestingLibraryModule (upval)
				ReactTestingLibraryModule.act(p2)
			end
		}
	end
}
DescribeFunction("React page binding", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), BindingCasesModule (copy), ItFunction (copy), config (copy), Expect (copy), Callback2 (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	
	for _, cas in BindingCasesModule.cases do
		ItFunction(cas.name, function()
			-- upvalues: cas (copy), config (upval), Expect (upval), Callback2 (upval), BindingCasesModule (upval)
			cas.run(config, Expect, function()
				-- upvalues: Callback2 (upval), BindingCasesModule (upval)
				return (Callback2(nil, {
					localeTables = { ["en-us"] = BindingCasesModule.localeTexts }
				}))
			end)
		end)
	end
end)
local config1 = { providers = 0, effects = 0 }

local function measured(p1)
	-- upvalues: TypedReactModule (copy), config1 (copy)
	local CreateElementFunction = TypedReactModule.createElement
	local UseEffectFunction = TypedReactModule.useEffect
	
	function TypedReactModule.createElement(FoundationProvider, ...)
		-- upvalues: config1 (upval), CreateElementFunction (copy)
		if type(FoundationProvider) == "table" and FoundationProvider._context ~= nil then
			config1.providers += 1
		end
		return CreateElementFunction(FoundationProvider, ...)
	end
	
	function TypedReactModule.useEffect(...)
		-- upvalues: config1 (upval), UseEffectFunction (copy)
		config1.effects += 1
		
		return UseEffectFunction(...)
	end
	
	local Success, Result = pcall(p1)
	TypedReactModule.createElement = CreateElementFunction
	TypedReactModule.useEffect = UseEffectFunction
	
	if not Success then
		error(Result)
	end
	return Result
end

local MemoResult = TypedReactModule.memo(function(p1)
	-- upvalues: measured (copy), UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy)
	return (measured(function()
		-- upvalues: p1 (copy), UseViewModelModule (upval), TypedReactModule (upval), FoundationModule (upval)
		local ViewModel = p1.viewModel
		
		return TypedReactModule.createElement(FoundationModule.Text, { Text = UseViewModelModule(ViewModel)(ViewModel.label) })
	end))
end)

local function screenOf(RenderResult)
	-- upvalues: Callback (copy), ReactTestingLibraryModule (copy)
	return {
		hasText = function(p1): boolean
			-- upvalues: RenderResult (copy)
			return RenderResult.queryByText(p1) ~= nil
		end,
		hasTestId = function(p1): boolean
			-- upvalues: RenderResult (copy)
			return RenderResult.queryByTestId(p1) ~= nil
		end,
		click = function(p1)
			-- upvalues: Callback (upval), RenderResult (copy)
			Callback(RenderResult.getByText(p1))
		end,
		act = function(p1)
			-- upvalues: ReactTestingLibraryModule (upval)
			ReactTestingLibraryModule.act(p1)
		end
	}
end

local config2 = {
	render = function(p1)
		-- upvalues: TypedReactModule (copy), MemoResult (copy), FoundationModule (copy), ReactTestingLibraryModule (copy), screenOf (copy), config1 (copy)
		local function element(List)
			-- upvalues: TypedReactModule (upval), MemoResult (upval), FoundationModule (upval)
			local Elements = {}
			
			for i, ViewModel in List do
				Elements[`Component{i}`] = TypedReactModule.createElement(MemoResult, { viewModel = ViewModel })
			end
			return TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, Elements)
		end
		
		local RenderResult = ReactTestingLibraryModule.render(element(p1))
		local ScreenOfResult = screenOf(RenderResult)
		
		function ScreenOfResult.rerender(p2)
			-- upvalues: RenderResult (copy), element (copy)
			RenderResult.rerender(element(p2))
		end
		
		function ScreenOfResult.unmount()
			-- upvalues: RenderResult (copy)
			RenderResult.unmount()
		end
		
		function ScreenOfResult.bindingWork()
			-- upvalues: config1 (upval)
			return config1
		end
		
		return ScreenOfResult
	end
}
DescribeFunction("React component binding", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), BindingCasesModule (copy), ItFunction (copy), config2 (copy), Expect (copy), Callback2 (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	
	for _, componentCas in BindingCasesModule.componentCases do
		ItFunction(componentCas.name, function()
			-- upvalues: componentCas (copy), config2 (upval), Expect (upval), Callback2 (upval)
			componentCas.run(config2, Expect, function()
				-- upvalues: Callback2 (upval)
				return (Callback2())
			end)
		end)
	end
end)

local function FocusView(p2)
	-- upvalues: UseViewModelModule (copy), UseDefaultFocusRefModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local ViewModel = p2.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	p2.onRef((UseDefaultFocusRefModule(ViewModel)))
	
	return TypedReactModule.createElement(FoundationModule.Text, { Text = UseViewModelModuleResult(ViewModel.label) })
end

local config3 = {
	render = function(ViewModel)
		-- upvalues: ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), FocusView (copy), screenOf (copy)
		local v1 = nil
		local ScreenOfResult = screenOf((ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Component = TypedReactModule.createElement(FocusView, {
				viewModel = ViewModel,
				onRef = function(p2)
					-- upvalues: v1 (ref)
					v1 = p2
				end
			})
		}))))
		
		function ScreenOfResult.receivedRef()
			-- upvalues: v1 (ref)
			return v1
		end
		
		return ScreenOfResult
	end
}
DescribeFunction("React default-focus View", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), BindingCasesModule (copy), ItFunction (copy), config3 (copy), Expect (copy), Callback2 (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	
	for _, focusCas in BindingCasesModule.focusCases do
		ItFunction(focusCas.name, function()
			-- upvalues: focusCas (copy), config3 (upval), Expect (upval), Callback2 (upval)
			focusCas.run(config3, Expect, function()
				-- upvalues: Callback2 (upval)
				return (Callback2())
			end)
		end)
	end
end)
local MemoResult1 = TypedReactModule.memo(function(p2)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local ViewModel = p2.viewModel
	
	return TypedReactModule.createElement(FoundationModule.View, { tag = "auto-xy col" }, {
		Label = TypedReactModule.createElement(FoundationModule.Text, {
			LayoutOrder = 1,
			Text = UseViewModelModule(ViewModel)(ViewModel.label)
		}),
		Badge = TypedReactModule.createElement(FoundationModule.Text, { LayoutOrder = 2, Text = p2.badge })
	})
end)
local config4 = {
	render = function(ViewModel, Badge, Extra)
		-- upvalues: ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), MemoResult1 (copy), screenOf (copy)
		return (screenOf((ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Component = TypedReactModule.createElement(MemoResult1, { viewModel = ViewModel, badge = Badge, extra = Extra })
		})))))
	end
}
DescribeFunction("React View slots", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), BindingCasesModule (copy), ItFunction (copy), config4 (copy), Expect (copy), Callback2 (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	
	for _, slotCas in BindingCasesModule.slotCases do
		ItFunction(slotCas.name, function()
			-- upvalues: slotCas (copy), config4 (upval), Expect (upval), Callback2 (upval)
			slotCas.run(config4, Expect, function()
				-- upvalues: Callback2 (upval)
				return (Callback2())
			end)
		end)
	end
end)