local JestGlobalsModule = require(script:FindFirstAncestor("CollectionViews").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local VariableItemWidthPagingModule = require(script.Parent.variableItemWidthPaging)
DescribeFunction("variableItemWidthPaging.clampCanvasX", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), VariableItemWidthPagingModule (copy)
	ItFunction("stays within the canvas", function()
		-- upvalues: ExpectFunction (upval), VariableItemWidthPagingModule (upval)
		ExpectFunction(VariableItemWidthPagingModule.clampCanvasX(500, 1000, 300)).toBe(500)
		ExpectFunction(VariableItemWidthPagingModule.clampCanvasX(900, 1000, 300)).toBe(700)
		ExpectFunction(VariableItemWidthPagingModule.clampCanvasX(-5, 1000, 300)).toBe(0)
	end)
	ItFunction("is 0 when the canvas is narrower than the viewport", function()
		-- upvalues: ExpectFunction (upval), VariableItemWidthPagingModule (upval)
		ExpectFunction(VariableItemWidthPagingModule.clampCanvasX(220, 200, 300)).toBe(0)
	end)
end)