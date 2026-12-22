local Parent = script:FindFirstAncestor("AppComposition").Parent
local SetupCompositionStyleRulesModule = require(Parent.AppComposition.setupCompositionStyleRules)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseStyleSheetFunction = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact).useStyleSheet

return TypedReactModule.memo(function()
	-- upvalues: TypedReactModule (copy), UseStyleSheetFunction (copy), SetupCompositionStyleRulesModule (copy)
	local UseBindingResult, UseBindingResult2 = TypedReactModule.useBinding(nil)
	local UseStyleSheetResult = UseStyleSheetFunction()
	TypedReactModule.useLayoutEffect(function()
		-- upvalues: UseBindingResult (copy), UseStyleSheetResult (copy), SetupCompositionStyleRulesModule (upval)
		local Value = UseBindingResult:getValue()
		
		if Value and UseStyleSheetResult then
			Value:SetDerives({ UseStyleSheetResult })
			
			return SetupCompositionStyleRulesModule(Value)
		else
			return function() end
		end
	end, { UseBindingResult, UseStyleSheetResult })
	
	return TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
		CompositionStyleSheet = TypedReactModule.createElement("StyleSheet", { ref = UseBindingResult2 }),
		CompositionStyleLink = TypedReactModule.createElement("StyleLink", { StyleSheet = UseBindingResult })
	})
end)