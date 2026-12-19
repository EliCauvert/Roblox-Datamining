local Parent = script:FindFirstAncestor("PageRuntime").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.jest.isolateModules(function()
	-- upvalues: Parent (copy)
	require(Parent.SignalsReact)
end)
local SignalsReactUseMutableSource = game:SetFastFlagForTesting("SignalsReactUseMutableSource", true)
AfterAllFunction(function()
	-- upvalues: SignalsReactUseMutableSource (copy)
	game:SetFastFlagForTesting("SignalsReactUseMutableSource", SignalsReactUseMutableSource)
end)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local CreatePageViewModelModule = require(Parent.PageRuntime.createPageViewModel)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local UseRequiredViewModelModule = require(Parent.PageRuntime.View.React.useRequiredViewModel)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEachFunction)
local config = {
	name = "Shared",
	viewModel = function(_)
		return { label = "shared" }
	end
}
local config1 = {
	name = "Echo",
	viewModel = function(p1)
		return { inputs = p1.inputs }
	end
}

local function ReadInputs(p1)
	-- upvalues: SignalsReactModule (copy)
	p1.onRead(SignalsReactModule.useSignalState(p1.inputs).label)
	
	return nil
end

local function drawnLabel(p1)
	-- upvalues: ReactTestingLibraryModule (copy), TypedReactModule (copy), ReadInputs (copy)
	local v1 = nil
	ReactTestingLibraryModule.render(TypedReactModule.createElement(ReadInputs, {
		inputs = p1.inputs,
		onRead = function(Label)
			-- upvalues: v1 (ref)
			v1 = Label
		end
	}))
	
	return v1
end

DescribeFunction("a static child on the mutable-source path", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), ItFunction (copy), Callback (copy), CreateViewModelParentModule (copy), config (copy), UseRequiredViewModelModule (copy), TypedReactModule (copy), ExpectFunction (copy), config1 (copy), drawnLabel (copy), SignalsModule (copy), SignalsReactModule (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("is read by useRequiredViewModel and draws", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), config (upval), UseRequiredViewModelModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), ExpectFunction (upval)
		Callback()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local t = {}
		local Child = ViewModelParentModule.createChild(config, function()
			-- upvalues: t (copy)
			return t
		end)
		local Label = nil
		ReactTestingLibraryModule.render(TypedReactModule.createElement(function()
			-- upvalues: UseRequiredViewModelModule (upval), Child (copy), Label (ref)
			local Shared = UseRequiredViewModelModule(Child, "shared")
			Label = if Shared then Shared.label else nil
			
			return nil
		end))
		ExpectFunction(Label).toBe("shared")
		ViewModelParentModule2()
	end)
	ItFunction("is read by useRequiredViewModel when an optional child is off (its inputs read no signal and are nil)", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), config (upval), UseRequiredViewModelModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), ExpectFunction (upval)
		Callback()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local OptionalChild = ViewModelParentModule.createOptionalChild(config, function()
			return nil
		end)
		local Count = 0
		local Label = "unset"
		ReactTestingLibraryModule.render(TypedReactModule.createElement(function()
			-- upvalues: Count (ref), UseRequiredViewModelModule (upval), OptionalChild (copy), Label (ref)
			Count += 1
			local Shared = UseRequiredViewModelModule(OptionalChild, "shared")
			Label = if Shared then Shared.label else nil
			
			return nil
		end))
		ExpectFunction(Count).toBe(1)
		ExpectFunction(Label).toBeNil()
		ViewModelParentModule2()
	end)
	ItFunction("lets a View read a static child's inputs getter as a state source", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), config1 (upval), ExpectFunction (upval), drawnLabel (upval)
		Callback()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		ExpectFunction((drawnLabel((ViewModelParentModule.createChild(config1, function()
			return { label = "echo" }
		end)(false))))).toBe("echo")
		ViewModelParentModule2()
	end)
	ItFunction("lets a View read a static lazy child's inputs getter as a state source", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), config1 (upval), ExpectFunction (upval), drawnLabel (upval)
		Callback()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local LazyChild, LazyChild2 = ViewModelParentModule.createLazyChild(config1, function()
			return { label = "lazy" }
		end)
		local Callback1: () -> () = LazyChild2()
		ExpectFunction((drawnLabel((LazyChild(false))))).toBe("lazy")
		Callback1()
		ViewModelParentModule2()
	end)
	ItFunction("renders nil, without throwing, for a child whose tracked inputs are nil (the problem is reported)", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), SignalsModule (upval), config (upval), UseRequiredViewModelModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local Signal = SignalsModule.createSignal(0)
		local Child = ViewModelParentModule.createChild(config, function(p1)
			-- upvalues: Signal (copy)
			Signal(p1)
			
			return nil
		end)
		local Label = "unset"
		ReactTestingLibraryModule.render(TypedReactModule.createElement(function()
			-- upvalues: UseRequiredViewModelModule (upval), Child (copy), Label (ref)
			local Shared = UseRequiredViewModelModule(Child, "shared")
			Label = if Shared then Shared.label else nil
			
			return nil
		end))
		ExpectFunction(Label).toBeNil()
		ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
		ViewModelParentModule2()
	end)
	ItFunction("tracks versions for a field reading a changing signal and a static context.inputs together", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), SignalsModule (upval), config1 (upval), SignalsReactModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), ExpectFunction (upval)
		Callback()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local Signal, Signal2 = SignalsModule.createSignal(0)
		local v1 = ViewModelParentModule.createChild(config1, function()
			return { label = "mixed" }
		end)(false)
		
		local function v46(p1): string
			-- upvalues: v1 (copy), Signal (copy)
			return v1.inputs(p1).label .. ":" .. tostring(Signal(p1))
		end
		
		local List = {}
		ReactTestingLibraryModule.render(TypedReactModule.createElement(function()
			-- upvalues: SignalsReactModule (upval), v46 (copy), List (copy)
			table.insert(List, (SignalsReactModule.useSignalState(v46)))
			
			return nil
		end))
		ExpectFunction(List[#List]).toBe("mixed:0")
		ReactTestingLibraryModule.act(function()
			-- upvalues: Signal2 (copy)
			Signal2(1)
		end)
		ExpectFunction(List[#List]).toBe("mixed:1")
		ReactTestingLibraryModule.act(function()
			-- upvalues: Signal2 (copy)
			Signal2(2)
		end)
		ExpectFunction(List[#List]).toBe("mixed:2")
		ViewModelParentModule2()
	end)
end)
DescribeFunction("a page ViewModel context's default getters on the mutable-source path", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), ItFunction (copy), Callback (copy), CreatePageFunction (copy), JsonAdapterModule (copy), CreatePageViewModelModule (copy), SignalsReactModule (copy), TypedReactModule (copy), ExpectFunction (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("lets a View read the default context.presentation as a state source", function()
		-- upvalues: Callback (upval), CreatePageFunction (upval), JsonAdapterModule (upval), CreatePageViewModelModule (upval), SignalsReactModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), ExpectFunction (upval)
		Callback()
		local Page = CreatePageFunction({
			definition = table.freeze({ name = "static", title = "Static" }),
			adapter = JsonAdapterModule
		})
		local Presentation = nil
		local _, PageViewModelModule2 = CreatePageViewModelModule({
			resource = Page,
			create = function(p1)
				-- upvalues: Presentation (ref)
				Presentation = p1.presentation
				
				return {}
			end
		})
		local UseSignalStateResult = nil
		ReactTestingLibraryModule.render(TypedReactModule.createElement(function()
			-- upvalues: SignalsReactModule (upval), Presentation (ref), UseSignalStateResult (ref)
			UseSignalStateResult = SignalsReactModule.useSignalState(Presentation)
			
			return nil
		end))
		ExpectFunction(UseSignalStateResult).toBe("page")
		PageViewModelModule2()
	end)
end)