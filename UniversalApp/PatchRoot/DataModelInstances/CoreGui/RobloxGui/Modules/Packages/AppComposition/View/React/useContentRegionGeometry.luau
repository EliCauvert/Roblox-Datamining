local Parent = script:FindFirstAncestor("AppComposition").Parent
local GetCompositionLayoutModule = require(Parent.AppComposition.getCompositionLayout)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)
local Frozen = table.freeze({})

return function(p1)
	-- upvalues: GetCompositionLayoutModule (copy), SignalsReactModule (copy), TypedReactModule (copy), Frozen (copy)
	local CompositionLayoutModule = GetCompositionLayoutModule()
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding(CompositionLayoutModule.getLayout)
	local UseSignalBindingResult1 = SignalsReactModule.useSignalBinding(CompositionLayoutModule.getMaxWidths)
	
	return TypedReactModule.useMemo(function()
		-- upvalues: p1 (copy), Frozen (upval), UseSignalBindingResult (copy), UseSignalBindingResult1 (copy)
		if p1 == "none" then
			return Frozen
		else
			local MapResult = UseSignalBindingResult:map(function(p2): UDim
				return UDim.new(0, p2.margin)
			end)
			
			return {
				AnchorPoint = Vector2.new(0.5, 0),
				Position = UDim2.fromScale(0.5, 0),
				padding = { left = MapResult, right = MapResult },
				sizeConstraint = {
					MaxSize = UseSignalBindingResult1:map(function(p2): Vector2
						-- upvalues: p1 (upval)
						return Vector2.new(if p1 == "detail" then p2.detail else p2.discovery, 1e999)
					end)
				}
			}
		end
	end, { p1, UseSignalBindingResult, UseSignalBindingResult1 })
end