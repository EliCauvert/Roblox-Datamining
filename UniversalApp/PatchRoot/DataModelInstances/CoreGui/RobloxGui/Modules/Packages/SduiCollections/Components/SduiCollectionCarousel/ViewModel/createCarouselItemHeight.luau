local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local Parent1 = Components.Parent
local BudgetFunction = require(Parent.LayoutCore.textLinesHeight).budget
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent.Signals)
local ItemHeightModeModule = require(Parent1.ItemHeightMode)

return function(p1, p2)
	-- upvalues: GetRuntimeHostFunction (copy), SignalsModule (copy), BudgetFunction (copy), ItemHeightModeModule (copy)
	local ItemConfigsFunction = p2.itemConfigs
	
	local function _(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).itemHeightMode
	end
	
	local _ = function(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).itemHeightFromWidth
	end
	
	local _ = function(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).preferredTextSizeLineCount
	end
	
	local DisplayStore = GetRuntimeHostFunction().getDisplayStore()
	local GetTokenScaleFunction = DisplayStore.getTokenScale
	local Computed = SignalsModule.createComputed(function(p3)
		-- upvalues: BudgetFunction (upval), DisplayStore (copy), p1 (copy)
		return BudgetFunction(DisplayStore.getTextSizeOffset(p3), p1.inputs(p3).preferredTextSizeLineCount)
	end)
	local Computed1 = SignalsModule.createComputed(function(p3)
		-- upvalues: p1 (copy), ItemHeightModeModule (upval)
		return if p1.inputs(p3).itemHeightMode == ItemHeightModeModule.Uniform then nil elseif p1.inputs(p3).itemHeightMode == ItemHeightModeModule.Auto then nil else p1.inputs(p3).itemHeightFromWidth
	end)
	
	return {
		isUniform = function(p3): boolean
			-- upvalues: p1 (copy), ItemHeightModeModule (upval)
			return p1.inputs(p3).itemHeightMode == ItemHeightModeModule.Uniform
		end,
		isAutoHeight = SignalsModule.createComputed(function(p3): boolean
			-- upvalues: Computed1 (copy), ItemConfigsFunction (copy)
			return Computed1(p3) == nil and #ItemConfigsFunction(p3) > 0
		end),
		getItemHeight = SignalsModule.createComputed(function(p3)
			-- upvalues: Computed1 (copy), GetTokenScaleFunction (copy), Computed (copy)
			local ComputedResult = Computed1(p3)
			local TokenScale = GetTokenScaleFunction(p3)
			local ComputedResult1 = Computed(p3)
			
			return function(p4)
				-- upvalues: ComputedResult (copy), TokenScale (copy), ComputedResult1 (copy)
				return if ComputedResult then p4 * ComputedResult.Scale + ComputedResult.Offset * TokenScale + (ComputedResult1 or 0) else 0
			end
		end)
	}
end