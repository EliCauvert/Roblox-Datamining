local Parent = script:FindFirstAncestor("PageRuntime").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ActFunction = ReactTestingLibraryModule.act
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)
DescribeFunction("useViewModel", function()
	-- upvalues: ItFunction (copy), SignalsModule (copy), UseViewModelModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), ExpectFunction (copy), ActFunction (copy)
	ItFunction("re-renders when a getter the View read changes", function()
		-- upvalues: SignalsModule (upval), UseViewModelModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), ExpectFunction (upval), ActFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal(1)
		local config = { count = Signal }
		local Count = 0
		ReactTestingLibraryModule.render(TypedReactModule.createElement(function()
			-- upvalues: UseViewModelModule (upval), config (copy), Count (ref)
			local _ = UseViewModelModule(config)(config.count)
			Count += 1
			
			return nil
		end))
		ExpectFunction(Count).toBe(1)
		ActFunction(function()
			-- upvalues: Signal2 (copy)
			Signal2(2)
		end)
		ExpectFunction(Count).toBe(2)
	end)
	ItFunction("read in a callback returns the current value and subscribes to nothing", function()
		-- upvalues: SignalsModule (upval), UseViewModelModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), ExpectFunction (upval), ActFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal(1)
		local A, A2 = SignalsModule.createSignal("a")
		local config = { count = Signal }
		local Count = 0
		local v1 = nil
		local v2 = nil
		ReactTestingLibraryModule.render(TypedReactModule.createElement(function()
			-- upvalues: UseViewModelModule (upval), config (copy), Count (ref), v1 (ref), A (copy), v2 (ref)
			local UseViewModelModuleResult = UseViewModelModule(config)
			local _ = UseViewModelModuleResult(config.count)
			Count += 1
			
			v1 = function()
				-- upvalues: UseViewModelModuleResult (copy), A (upval)
				return UseViewModelModuleResult(A)
			end
			
			v2 = function()
				-- upvalues: UseViewModelModuleResult (copy), config (upval)
				return UseViewModelModuleResult(config.count)
			end
			
			return nil
		end))
		local Rendered = assert(v1, "rendered")
		local Rendered1 = assert(v2, "rendered")
		ExpectFunction(Rendered()).toBe("a")
		ActFunction(function()
			-- upvalues: A2 (copy)
			A2("b")
		end)
		ExpectFunction(Rendered()).toBe("b")
		ExpectFunction(Count).toBe(1)
		ActFunction(function()
			-- upvalues: Signal2 (copy), ExpectFunction (upval), Rendered1 (copy)
			Signal2(5)
			ExpectFunction(Rendered1()).toBe(5)
		end)
	end)
	ItFunction("also re-renders on a ViewModel getter the View did not read (one props getter over every state getter, as main)", function()
		-- upvalues: SignalsModule (upval), UseViewModelModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), ActFunction (upval), ExpectFunction (upval)
		local Signal = SignalsModule.createSignal(1)
		local Signal1, Signal2 = SignalsModule.createSignal(1)
		local config = { first = Signal, second = Signal1 }
		local Count = 0
		ReactTestingLibraryModule.render(TypedReactModule.createElement(function()
			-- upvalues: UseViewModelModule (upval), config (copy), Count (ref)
			local _ = UseViewModelModule(config)(config.first)
			Count += 1
			
			return nil
		end))
		ActFunction(function()
			-- upvalues: Signal2 (copy)
			Signal2(2)
		end)
		ExpectFunction(Count).toBe(2)
	end)
end)