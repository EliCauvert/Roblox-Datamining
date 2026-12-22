local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent
local BudgetFunction = require(Components.Parent.Parent.LayoutCore.textLinesHeight).budget
local CapItemHeightModule = require(Parent.capItemHeight)

return function(p1, p2)
	-- upvalues: BudgetFunction (copy), CapItemHeightModule (copy)
	local function _(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).itemHeightFromWidth
	end
	
	local _ = function(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).preferredTextSizeLineCount
	end
	
	local _ = function(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).maxItemHeight
	end
	
	local Scale = nil
	local Offset = nil
	local TokenScale = nil
	local v1 = nil
	local MaxItemHeight = nil
	local v2 = nil
	
	return function(p3)
		-- upvalues: p1 (copy), p2 (copy), BudgetFunction (upval), v2 (ref), Scale (ref), Offset (ref), TokenScale (ref), v1 (ref), MaxItemHeight (ref), CapItemHeightModule (upval)
		local ItemHeightFromWidth = p1.inputs(p3).itemHeightFromWidth
		local TokenScale1 = p2.getTokenScale(p3)
		local BudgetResult = BudgetFunction(p2.getTextSizeOffset(p3), p1.inputs(p3).preferredTextSizeLineCount)
		local MaxItemHeight1 = p1.inputs(p3).maxItemHeight
		
		if v2 == nil or Scale ~= ItemHeightFromWidth.Scale or Offset ~= ItemHeightFromWidth.Offset or TokenScale ~= TokenScale1 or v1 ~= BudgetResult or MaxItemHeight ~= MaxItemHeight1 then
			Scale = ItemHeightFromWidth.Scale
			Offset = ItemHeightFromWidth.Offset
			TokenScale = TokenScale1
			v1 = BudgetResult
			MaxItemHeight = MaxItemHeight1
			
			v2 = function(p4)
				-- upvalues: CapItemHeightModule (upval), ItemHeightFromWidth (copy), TokenScale1 (copy), BudgetResult (copy), MaxItemHeight1 (copy)
				return CapItemHeightModule(p4 * ItemHeightFromWidth.Scale + ItemHeightFromWidth.Offset * TokenScale1 + BudgetResult, MaxItemHeight1, TokenScale1)
			end
		end
		return v2
	end
end