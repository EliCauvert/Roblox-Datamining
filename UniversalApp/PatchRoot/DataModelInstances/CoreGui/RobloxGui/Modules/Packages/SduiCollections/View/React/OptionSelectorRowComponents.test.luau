local JestGlobalsModule = require(script:FindFirstAncestor("React").Parent.Parent.Parent.Dev.JestGlobals)
local CollectionGridViewsModule = require(script.Parent.ListRows.collectionGridViews)
local OptionSelectorRowComponentsModule = require(script.Parent.ListRows.optionSelectorRowComponents)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.describe("optionSelectorRowComponents", function()
	-- upvalues: ItFunction (copy), CollectionGridViewsModule (copy), ExpectFunction (copy), OptionSelectorRowComponentsModule (copy)
	ItFunction("SHOULD draw every row kind of the grid it expands with the grid's View, plus its own optionRow", function()
		-- upvalues: CollectionGridViewsModule (upval), ExpectFunction (upval), OptionSelectorRowComponentsModule (upval)
		for i, value in CollectionGridViewsModule do
			ExpectFunction(OptionSelectorRowComponentsModule[i]).toBe(value)
		end
		ExpectFunction(OptionSelectorRowComponentsModule.optionRow).never.toBeNil()
	end)
end)