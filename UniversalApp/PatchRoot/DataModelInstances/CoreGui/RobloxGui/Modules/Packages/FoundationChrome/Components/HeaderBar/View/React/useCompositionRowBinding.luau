local Parent = script:FindFirstAncestor("FoundationChrome").Parent
local WholePixelsModule = require(Parent.LayoutCore.wholePixels)
local UseContentRegionGeometryModule = require(Parent.AppComposition.View.React.useContentRegionGeometry)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseTokensFunction = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact).useTokens

return function(p1, p2, p3)
	-- upvalues: UseContentRegionGeometryModule (copy), UseTokensFunction (copy), WholePixelsModule (copy), TypedReactModule (copy)
	local UseContentRegionGeometryModuleResult = UseContentRegionGeometryModule(p1)
	local UseTokensResult = UseTokensFunction()
	local WholePixelsModuleResult = WholePixelsModule(UseTokensResult.Padding.Medium)
	local WholePixelsModuleResult1 = WholePixelsModule(UseTokensResult.Size.Size_100)
	
	return {
		geometry = UseContentRegionGeometryModuleResult,
		padding = TypedReactModule.useMemo(function()
			-- upvalues: UseContentRegionGeometryModuleResult (copy), p3 (copy), WholePixelsModuleResult (copy), WholePixelsModuleResult1 (copy)
			local Padding = UseContentRegionGeometryModuleResult.padding
			
			if Padding and p3 then
				local function _(p4)
					-- upvalues: WholePixelsModuleResult (upval)
					return function(p5): UDim
						-- upvalues: WholePixelsModuleResult (upval), p4 (copy)
						return UDim.new(0, math.max(0, p5.Offset - WholePixelsModuleResult) - p4)
					end
				end
				
				local v1 = 0
				
				return {
					left = Padding.left:map(function(p4): UDim
						-- upvalues: WholePixelsModuleResult (upval), v1 (copy)
						return UDim.new(0, math.max(0, p4.Offset - WholePixelsModuleResult) - v1)
					end),
					right = Padding.right:map(function(p4): UDim
						-- upvalues: WholePixelsModuleResult (upval), WholePixelsModuleResult1 (copy)
						return UDim.new(0, math.max(0, p4.Offset - WholePixelsModuleResult) - WholePixelsModuleResult1)
					end)
				}
			else
				return Padding
			end
		end, {
			UseContentRegionGeometryModuleResult,
			p3,
			WholePixelsModuleResult,
			WholePixelsModuleResult1
		}),
		position = TypedReactModule.useMemo(function(): UDim2
			-- upvalues: UseContentRegionGeometryModuleResult (copy), p2 (copy)
			return UDim2.new(if UseContentRegionGeometryModuleResult.Position then UseContentRegionGeometryModuleResult.Position.X.Scale else 0, 0, 0, p2 or 0)
		end, { p2, UseContentRegionGeometryModuleResult })
	}
end