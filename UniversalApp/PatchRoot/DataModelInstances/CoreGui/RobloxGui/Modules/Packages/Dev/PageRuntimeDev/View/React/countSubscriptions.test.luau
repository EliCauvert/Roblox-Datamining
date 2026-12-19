local Parent = script:FindFirstAncestor("PageRuntimeDev").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local CountSubscriptionsModule = require(script.Parent.countSubscriptions)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.afterEach(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)
DescribeFunction("countSubscriptions", function()
	-- upvalues: ItFunction (copy), SignalsReactModule (copy), SignalsModule (copy), ExpectFunction (copy), CountSubscriptionsModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy)
	ItFunction("counts each signal read a render makes through both SignalsReact hooks, and restores them", function()
		-- upvalues: SignalsReactModule (upval), SignalsModule (upval), ExpectFunction (upval), CountSubscriptionsModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval)
		local Copy = table.clone(SignalsReactModule)
		local Signal = SignalsModule.createSignal(1)
		
		local function Reader()
			-- upvalues: SignalsReactModule (upval), Signal (copy)
			SignalsReactModule.useSignalState(Signal)
			SignalsReactModule.useSignalBinding(Signal)
			
			return nil
		end
		
		local function Plain()
			return nil
		end
		
		ExpectFunction(CountSubscriptionsModule(function()
			-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), Plain (copy)
			ReactTestingLibraryModule.render(TypedReactModule.createElement(Plain))
		end)).toBe(0)
		ExpectFunction(CountSubscriptionsModule(function()
			-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), Reader (copy)
			ReactTestingLibraryModule.render(TypedReactModule.createElement(Reader))
		end)).toBe(2)
		ExpectFunction(table.clone(SignalsReactModule)).toEqual(Copy)
	end)
end)