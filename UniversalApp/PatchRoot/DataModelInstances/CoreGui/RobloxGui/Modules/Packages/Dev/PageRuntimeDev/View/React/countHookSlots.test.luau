local Parent = script:FindFirstAncestor("PageRuntimeDev").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CountHookSlotsModule = require(script.Parent.countHookSlots)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.describe("countHookSlots", function()
	-- upvalues: ItFunction (copy), TypedReactModule (copy), CountHookSlotsModule (copy), ExpectFunction (copy), ReactTestingLibraryModule (copy)
	ItFunction("SHOULD leave React's hooks as found when counters stop out of order", function()
		-- upvalues: TypedReactModule (upval), CountHookSlotsModule (upval), ExpectFunction (upval)
		local config = {
			useRef = TypedReactModule.useRef,
			useMemo = TypedReactModule.useMemo,
			useEffect = TypedReactModule.useEffect
		}
		local CountHookSlotsModuleResult = CountHookSlotsModule()
		local CountHookSlotsModuleResult1 = CountHookSlotsModule()
		CountHookSlotsModuleResult.stop()
		CountHookSlotsModuleResult1.stop()
		ExpectFunction(TypedReactModule.useRef).toBe(config.useRef)
		ExpectFunction(TypedReactModule.useMemo).toBe(config.useMemo)
		ExpectFunction(TypedReactModule.useEffect).toBe(config.useEffect)
	end)
	ItFunction("SHOULD leave a hook alone that someone else put back while the counter ran", function()
		-- upvalues: TypedReactModule (upval), CountHookSlotsModule (upval), ExpectFunction (upval)
		local UseEffectFunction = TypedReactModule.useEffect
		
		function TypedReactModule.useEffect(...)
			-- upvalues: UseEffectFunction (copy)
			return UseEffectFunction(...)
		end
		
		TypedReactModule.useEffect = UseEffectFunction
		CountHookSlotsModule().stop()
		ExpectFunction(TypedReactModule.useEffect).toBe(UseEffectFunction)
	end)
	ItFunction("SHOULD stop counting once stopped while a later counter keeps counting", function()
		-- upvalues: TypedReactModule (upval), CountHookSlotsModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local CountHookSlotsModuleResult = CountHookSlotsModule()
		local CountHookSlotsModuleResult1 = CountHookSlotsModule()
		CountHookSlotsModuleResult.stop()
		CountHookSlotsModuleResult.enter("a")
		CountHookSlotsModuleResult1.enter("b")
		ReactTestingLibraryModule.render(TypedReactModule.createElement(function()
			-- upvalues: TypedReactModule (copy)
			TypedReactModule.useRef(nil)
			
			return nil
		end))
		ExpectFunction(CountHookSlotsModuleResult.calls.a).toBeNil()
		ExpectFunction(CountHookSlotsModuleResult1.calls.b).toBe(1)
		CountHookSlotsModuleResult1.stop()
		ReactTestingLibraryModule.cleanup()
	end)
end)