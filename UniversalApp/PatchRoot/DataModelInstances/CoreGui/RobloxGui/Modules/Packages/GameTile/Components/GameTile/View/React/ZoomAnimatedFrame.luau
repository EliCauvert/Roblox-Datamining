local TypedReactModule = require(script:FindFirstAncestor("Components").Parent.Parent.TypedReact.TypedReact)
local UseZoomBindingModule = require(script.Parent.useZoomBinding)

local function _(p1: number): number
	return if p1 > 0.9 then 1 else p1
end

return TypedReactModule.memo(function(p1)
	-- upvalues: UseZoomBindingModule (copy), TypedReactModule (copy)
	local UseZoomBindingModuleResult = UseZoomBindingModule(p1.isZoomEnabled, p1.isReducedMotion)
	
	return TypedReactModule.createElement("Frame", {
		[TypedReactModule.Tag] = "data-testid=--sdui-game-tile-zoom",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UseZoomBindingModuleResult:map(function(p2: number): UDim2
			-- upvalues: p1 (copy)
			local v1 = if p2 > 0.9 then 1 else p2
			
			return UDim2.fromOffset(-p1.expansionOffsetX * v1 / 2, -p1.expansionOffsetTop * v1)
		end),
		Size = UseZoomBindingModuleResult:map(function(p2: number): UDim2
			-- upvalues: p1 (copy)
			local v1 = if p2 > 0.9 then 1 else p2
			
			return UDim2.new(1, p1.expansionOffsetX * v1, 1, p1.expansionOffsetTop * v1 + p1.expansionOffsetBottom * v1)
		end)
	}, p1.children)
end)