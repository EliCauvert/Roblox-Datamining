local Parent = script:FindFirstAncestor("PageRuntimeDev").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local CountNodesModule = require(script.Parent.countNodes)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.describe("countNodes", function()
	-- upvalues: ItFunction (copy), CountNodesModule (copy), SignalsModule (copy), ExpectFunction (copy)
	ItFunction("counts a direct createSignal, createComputed and createEffect once each", function()
		-- upvalues: CountNodesModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: SignalsModule (upval)
			SignalsModule.createSignal(0)
		end)
		local CountNodesModuleResult1 = CountNodesModule(function()
			-- upvalues: SignalsModule (upval)
			SignalsModule.createComputed(function(): number
				return 1
			end)
		end)
		local Effect: () -> () = nil
		local CountNodesModuleResult2 = CountNodesModule(function()
			-- upvalues: Effect (ref), SignalsModule (upval)
			Effect = SignalsModule.createEffect(function() end)
		end)
		ExpectFunction(CountNodesModuleResult).toEqual({ signals = 1, computeds = 0, effects = 0 })
		ExpectFunction(CountNodesModuleResult1).toEqual({ signals = 0, computeds = 1, effects = 0 })
		ExpectFunction(CountNodesModuleResult2).toEqual({ signals = 0, computeds = 0, effects = 1 })
		
		if Effect then
			Effect()
		end
	end)
	ItFunction("counts the nodes a PreRender handler the block connected makes while the block waits", function()
		-- upvalues: CountNodesModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local RunService = game:GetService("RunService")
		ExpectFunction((CountNodesModule(function()
			-- upvalues: RunService (copy), SignalsModule (upval)
			local Flag = false
			local PreRenderConnection = RunService.PreRender:Connect(function()
				-- upvalues: Flag (ref), SignalsModule (upval)
				if not Flag then
					Flag = true
					SignalsModule.createSignal(0)
				end
			end)
			while not Flag do
				RunService.PreRender:Wait()
			end
			PreRenderConnection:Disconnect()
		end))).toEqual({ signals = 1, computeds = 0, effects = 0 })
	end)
	ItFunction("counts a node made in an effect body", function()
		-- upvalues: CountNodesModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local Effect: () -> () = nil
		ExpectFunction((CountNodesModule(function()
			-- upvalues: Effect (ref), SignalsModule (upval)
			Effect = SignalsModule.createEffect(function()
				-- upvalues: SignalsModule (upval)
				SignalsModule.createSignal(0)
			end)
		end))).toEqual({ signals = 1, computeds = 0, effects = 1 })
		
		if Effect then
			Effect()
		end
	end)
end)