local Parent = script:FindFirstAncestor("React").Parent.Parent.Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local UsePreferredTextSizeLineBudgetModule = require(script.Parent.usePreferredTextSizeLineBudget)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
JestGlobalsModule.afterEach(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function Consumer()
	-- upvalues: UsePreferredTextSizeLineBudgetModule (copy)
	UsePreferredTextSizeLineBudgetModule(2)
	
	return nil
end

ItFunction("SHOULD mount a consumer on at most lua-apps' 1 effect and 1 subscription", function()
	-- upvalues: CountNodesModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), Consumer (copy), ExpectFunction (copy)
	local CountNodesModuleResult = CountNodesModule(function()
		-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), Consumer (upval)
		ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, { Consumer = TypedReactModule.createElement(Consumer) }))
	end)
	ExpectFunction(CountNodesModuleResult.effects).toBeLessThanOrEqual(1)
	ExpectFunction(CountNodesModuleResult.signals).toBeLessThanOrEqual(1)
end)