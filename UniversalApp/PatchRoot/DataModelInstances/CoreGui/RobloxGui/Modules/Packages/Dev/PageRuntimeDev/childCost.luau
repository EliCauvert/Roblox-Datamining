local SignalsModule = require(script:FindFirstAncestor("PageRuntimeDev").Parent.Parent.Signals)
local MeasureChildCostModule = require(script.Parent.measureChildCost)
local Frozen = table.freeze({
	name = "Minimal",
	viewModel = function(p1)
		-- upvalues: SignalsModule (copy)
		return {
			label = SignalsModule.createComputed(function(p2)
				-- upvalues: p1 (copy)
				return p1.inputs(p2).label
			end)
		}
	end
})

local function inputsOf(p1, p2)
	return { label = `item {p1} v{p2}` }
end

return function(): string
	-- upvalues: MeasureChildCostModule (copy), Frozen (copy), inputsOf (copy)
	local List = {
		"[childCost] with a View per child",
		MeasureChildCostModule.format((MeasureChildCostModule.measureChildCost({
			definition = Frozen,
			inputsOf = inputsOf,
			bind = function(p1, p2)
				p1.label(p2)
			end
		}))),
		"[childCost] headless (no Views)",
		MeasureChildCostModule.format((MeasureChildCostModule.measureChildCost({ definition = Frozen, inputsOf = inputsOf }))),
		"[childCost] primitives (retained bytes each)"
	}
	local PrimitivesResult = MeasureChildCostModule.primitives()
	local List1 = {}
	
	for i in PrimitivesResult do
		table.insert(List1, i)
	end
	table.sort(List1)
	
	for _, value in List1 do
		table.insert(List, `  {value}: {string.format("%.0f", PrimitivesResult[value])}`)
	end
	return table.concat(List, "\n")
end