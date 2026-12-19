local JestGlobalsModule = require(script:FindFirstAncestor("CollectionViews").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local VariablePagingModule = require(script.Parent.variablePaging)
DescribeFunction("createVariablePaging", function()
	-- upvalues: ItFunction (copy), VariablePagingModule (copy), ExpectFunction (copy)
	ItFunction("starts at the start with items to page to, as lua-apps' first state, with no scroller read", function()
		-- upvalues: VariablePagingModule (upval), ExpectFunction (upval)
		local VariablePagingModuleResult = VariablePagingModule(function()
			return {
				frame = nil,
				itemCount = 3,
				itemPadding = 0,
				readItemWidths = function()
					return { [0] = 0 }
				end
			}
		end)
		ExpectFunction(VariablePagingModuleResult.isLeftEnabled(false)).toBe(false)
		ExpectFunction(VariablePagingModuleResult.isRightEnabled(false)).toBe(true)
	end)
	ItFunction("starts with both off for an empty carousel, and updateEnabled with no scroller turns both off", function()
		-- upvalues: VariablePagingModule (upval), ExpectFunction (upval)
		local ItemCount = 0
		local VariablePagingModuleResult = VariablePagingModule(function()
			-- upvalues: ItemCount (ref)
			return {
				frame = nil,
				itemPadding = 0,
				itemCount = ItemCount,
				readItemWidths = function()
					return { [0] = 0 }
				end
			}
		end)
		ExpectFunction(VariablePagingModuleResult.isRightEnabled(false)).toBe(false)
		ItemCount = 3
		VariablePagingModuleResult.updateEnabled()
		ExpectFunction(VariablePagingModuleResult.isLeftEnabled(false)).toBe(false)
		ExpectFunction(VariablePagingModuleResult.isRightEnabled(false)).toBe(false)
	end)
end)