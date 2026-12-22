local Parent = script:FindFirstAncestor("PageRuntimeDev").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local CountOwnNodesModule = require(script.Parent.countOwnNodes)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.describe("countOwnNodes", function()
	-- upvalues: ItFunction (copy), CountOwnNodesModule (copy), SignalsModule (copy), ExpectFunction (copy)
	ItFunction("counts the unit's own nodes and leaves the setup and the shared baseline out", function()
		-- upvalues: CountOwnNodesModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local Effects = {}
		ExpectFunction((CountOwnNodesModule(function(p1)
			-- upvalues: SignalsModule (upval), Effects (copy)
			SignalsModule.createSignal(0)
			
			return function()
				-- upvalues: SignalsModule (upval), p1 (copy), Effects (upval)
				SignalsModule.createSignal(1)
				
				if not p1 then
					SignalsModule.createComputed(function(): number
						return 1
					end)
					table.insert(Effects, SignalsModule.createEffect(function() end))
				end
			end
		end))).toEqual({ signals = 0, computeds = 1, effects = 1 })
		
		for _, effect in Effects do
			effect()
		end
	end)
end)