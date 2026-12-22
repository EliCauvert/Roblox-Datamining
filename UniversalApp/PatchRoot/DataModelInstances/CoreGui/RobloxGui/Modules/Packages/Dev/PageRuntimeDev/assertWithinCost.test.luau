local JestGlobalsModule = require(script:FindFirstAncestor("PageRuntimeDev").Parent.Parent.Dev.JestGlobals)
local ParityCostsModule = require(script.Parent.Generated.ParityCosts)
local AssertWithinCostModule = require(script.Parent.assertWithinCost)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function effectsOnly()
	-- upvalues: ParityCostsModule (copy)
	for _, value in ParityCostsModule do
		local Effects = nil
		for _, value1 in value do
			Effects = value1.luaApps.effects
			
			if Effects ~= nil and value1.luaApps.signals == nil then
				return value1, Effects
			end
		end
	end
	error("no hot row states effects without signals")
end

local function _(p1): string
	-- upvalues: ExpectFunction (copy)
	local Success, Result = pcall(p1)
	ExpectFunction(Success).toBe(false)
	
	return (tostring(Result))
end

DescribeFunction("assertWithinCost", function()
	-- upvalues: ItFunction (copy), effectsOnly (copy), ExpectFunction (copy), AssertWithinCostModule (copy)
	ItFunction("SHOULD pass a count equal to lua-apps' and one under it", function()
		-- upvalues: effectsOnly (upval), ExpectFunction (upval), AssertWithinCostModule (upval)
		local EffectsOnlyResult, EffectsOnlyResult2 = effectsOnly()
		ExpectFunction(function()
			-- upvalues: AssertWithinCostModule (upval), EffectsOnlyResult (copy), EffectsOnlyResult2 (copy)
			AssertWithinCostModule(EffectsOnlyResult, { effects = EffectsOnlyResult2 })
		end).never.toThrow()
		ExpectFunction(function()
			-- upvalues: AssertWithinCostModule (upval), EffectsOnlyResult (copy)
			AssertWithinCostModule(EffectsOnlyResult, { effects = 0 })
		end).never.toThrow()
	end)
	ItFunction("SHOULD raise over lua-apps' count, naming the row, scenario, metric and both counts", function()
		-- upvalues: effectsOnly (upval), AssertWithinCostModule (upval), ExpectFunction (upval)
		local EffectsOnlyResult, EffectsOnlyResult2 = effectsOnly()
		local Success, Result = pcall(function()
			-- upvalues: AssertWithinCostModule (upval), EffectsOnlyResult (copy), EffectsOnlyResult2 (copy)
			AssertWithinCostModule(EffectsOnlyResult, { effects = EffectsOnlyResult2 + 1 })
		end)
		ExpectFunction(Success).toBe(false)
		local Text = tostring(Result)
		ExpectFunction(Text).toContain(`{EffectsOnlyResult.label} effects: measured {EffectsOnlyResult2 + 1} is over lua-apps' {EffectsOnlyResult2}`)
		ExpectFunction(Text).toContain("the row says ours")
	end)
	ItFunction("SHOULD raise on a count the row states no lua-apps count for, and on a call that passes none", function()
		-- upvalues: effectsOnly (upval), ExpectFunction (upval), AssertWithinCostModule (upval)
		local EffectsOnlyResult = effectsOnly()
		local Success, Result = pcall(function()
			-- upvalues: AssertWithinCostModule (upval), EffectsOnlyResult (copy)
			AssertWithinCostModule(EffectsOnlyResult, { effects = 0, signals = 0 })
		end)
		ExpectFunction(Success).toBe(false)
		ExpectFunction((tostring(Result))).toContain(`{EffectsOnlyResult.label} signals: the row states no lua-apps count to hold 0 under`)
		local Success1, Result1 = pcall(function()
			-- upvalues: AssertWithinCostModule (upval), EffectsOnlyResult (copy)
			AssertWithinCostModule(EffectsOnlyResult, { signals = 0 })
		end)
		ExpectFunction(Success1).toBe(false)
		ExpectFunction((tostring(Result1))).toContain("the row states no lua-apps count")
		local Success2, Result2 = pcall(function()
			-- upvalues: AssertWithinCostModule (upval), EffectsOnlyResult (copy)
			AssertWithinCostModule(EffectsOnlyResult, {})
		end)
		ExpectFunction(Success2).toBe(false)
		ExpectFunction((tostring(Result2))).toContain("nothing was checked")
	end)
	ItFunction("SHOULD hold hook slots under lua-apps' count like any other metric", function()
		-- upvalues: ExpectFunction (upval), AssertWithinCostModule (upval)
		local config = {
			label = "row mount",
			luaApps = { hookSlots = 3 },
			ours = { hookSlots = 3 }
		}
		ExpectFunction(function()
			-- upvalues: AssertWithinCostModule (upval), config (copy)
			AssertWithinCostModule(config, { hookSlots = 3 })
		end).never.toThrow()
		local Success, Result = pcall(function()
			-- upvalues: AssertWithinCostModule (upval), config (copy)
			AssertWithinCostModule(config, { hookSlots = 4 })
		end)
		ExpectFunction(Success).toBe(false)
		ExpectFunction((tostring(Result))).toContain("row mount hookSlots: measured 4 is over lua-apps' 3 (the row says ours 3)")
	end)
end)