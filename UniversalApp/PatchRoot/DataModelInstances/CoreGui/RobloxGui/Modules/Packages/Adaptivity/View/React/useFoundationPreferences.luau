local TypedReactModule = require(script:FindFirstAncestor("Adaptivity").Parent.TypedReact.TypedReact)
local UsePreferredTextSizeModule = require(script.Parent.usePreferredTextSize)
local UseReducedMotionModule = require(script.Parent.useReducedMotion)
local UseTokenScaleModule = require(script.Parent.useTokenScale)

return function()
	-- upvalues: UsePreferredTextSizeModule (copy), UseTokenScaleModule (copy), UseReducedMotionModule (copy), TypedReactModule (copy)
	local UsePreferredTextSizeModuleResult = UsePreferredTextSizeModule()
	local UseTokenScaleModuleResult = UseTokenScaleModule()
	local UseReducedMotionModuleResult = UseReducedMotionModule()
	
	return TypedReactModule.useMemo(function()
		-- upvalues: UsePreferredTextSizeModuleResult (copy), UseTokenScaleModuleResult (copy), UseReducedMotionModuleResult (copy)
		return {
			preferredTextSize = UsePreferredTextSizeModuleResult,
			scale = UseTokenScaleModuleResult,
			reducedMotion = UseReducedMotionModuleResult
		}
	end, {
		UsePreferredTextSizeModuleResult,
		UseTokenScaleModuleResult,
		UseReducedMotionModuleResult
	})
end