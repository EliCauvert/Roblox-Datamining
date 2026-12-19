local Parent = script:FindFirstAncestor("PageRuntime").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseDefaultFocusRefModule = require(Parent.PageRuntime.View.React.useDefaultFocusRef)

local function noDefaultFocusRef(_)
	return nil
end

return function(Callback, p1)
	-- upvalues: noDefaultFocusRef (copy), UseDefaultFocusRefModule (copy), TypedReactModule (copy)
	local UseDefaultFocusRefModule1 = if p1 == nil or p1.isFocusTarget ~= false then UseDefaultFocusRefModule else noDefaultFocusRef
	
	return TypedReactModule.memo(function(p2)
		-- upvalues: UseDefaultFocusRefModule1 (copy), TypedReactModule (upval), Callback (copy)
		local UseDefaultFocusRefModuleResult = UseDefaultFocusRefModule1(p2.viewModel)
		
		return TypedReactModule.createElement(Callback(), (TypedReactModule.useMemo(function()
			-- upvalues: p2 (copy), UseDefaultFocusRefModuleResult (copy)
			return {
				viewModel = p2.viewModel,
				defaultFocusRef = UseDefaultFocusRefModuleResult
			}
		end, { p2.viewModel, UseDefaultFocusRefModuleResult })))
	end)
end