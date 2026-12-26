-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Graphing = script:FindFirstAncestor("Graphing")
local ReactModule = require(Graphing.Parent.React)
local TypesModule = require(Graphing.Types)
local UseViewportBindingModule = require(Graphing.Util.useViewportBinding)
local UseViewportBindingFunction = UseViewportBindingModule.useViewportBinding
local UseViewportVisibilityFunction = UseViewportBindingModule.useViewportVisibility

local function isX(Side): boolean --[[ Line: 31 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: TypesModule (copy)
	return Side == TypesModule.SIDE_TOP or Side == TypesModule.SIDE_BOTTOM
end

function SidePositioner(p1)
	-- upvalues: UseViewportBindingFunction (copy), TypesModule (copy), UseViewportVisibilityFunction (copy), ReactModule (copy), isX (copy)
	local UseViewportBindingResult = UseViewportBindingFunction(function(p2): UDim2
		-- upvalues: p1 (copy), TypesModule (upval), isX (upval)
		local XScale = 0
		local YScale = 0
		local Side = p1.Side
		
		if isX(Side) then
			XScale = p2.plotToViewX(p1.Position)
			
			if p1.Side == TypesModule.SIDE_BOTTOM then
				YScale = 1
			end
		else
			YScale = p2.plotToViewY(p1.Position)
			
			if p1.Side == TypesModule.SIDE_RIGHT then
				XScale = 1
			end
		end
		return UDim2.fromScale(XScale, YScale)
	end, { p1.Side, p1.Position })
	
	if UseViewportVisibilityFunction(function(p2)
		-- upvalues: p1 (copy), TypesModule (upval), isX (upval)
		local Side = p1.Side
		local IsX: boolean = isX(Side)
		
		return if IsX then p2.isPointInViewportX(p1.Position) else p2.isPointInViewportY(p1.Position)
	end, { p1.Side, p1.Position }) then
		return ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UseViewportBindingResult,
			Size = UDim2.fromOffset(0, 0),
			ZIndex = p1.ZIndex
		}, p1.children)
	else
		return nil
	end
end

return SidePositioner