local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local BudgetFunction = require(Parent.LayoutCore.textLinesHeight).budget

return function(p1)
	-- upvalues: TypedFoundationHooksReactModule (copy), BudgetFunction (copy)
	return BudgetFunction(TypedFoundationHooksReactModule.useTextSizeOffset(), p1)
end