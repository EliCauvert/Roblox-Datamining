local Parent = script:FindFirstAncestor("Components").Parent.Parent
local GetStoreModule = require(Parent.DesignTokens.getStore)
local GetEstimatedListHeightModule = require(Parent.SduiRenderer.getEstimatedListHeight)
local SignalsModule = require(Parent.Signals)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)

return function(p1, p2)
	-- upvalues: SignalsModule (copy), TypedTutilsModule (copy), GetEstimatedListHeightModule (copy), GetStoreModule (copy)
	local Computed = SignalsModule.createComputed(function(p3)
		-- upvalues: p2 (copy), p1 (copy)
		return {
			automaticSize = if p2.isAutoHeight(p3) or p2.isUniform(p3) then Enum.AutomaticSize.Y else nil,
			header = p1.inputs(p3).headerComponent
		}
	end, TypedTutilsModule.shallowEqual)
	
	return {
		automaticSize = function(p3)
			-- upvalues: Computed (copy)
			return Computed(p3).automaticSize
		end,
		createEstimate = function(Callback)
			-- upvalues: Computed (copy), GetEstimatedListHeightModule (upval), GetStoreModule (upval)
			return function(p3)
				-- upvalues: Computed (upval), Callback (copy), GetEstimatedListHeightModule (upval), GetStoreModule (upval)
				local ComputedResult = Computed(p3)
				
				if ComputedResult.automaticSize ~= nil then
					return nil
				end
				local Rounded = math.round(Callback(p3).itemSize(p3)(p3).Y)
				
				if ComputedResult.header == nil then
					return Rounded
				else
					local EstimatedListHeightModule = GetEstimatedListHeightModule(ComputedResult.header, p3)
					
					return if EstimatedListHeightModule == nil then nil else EstimatedListHeightModule + GetStoreModule().getTokens(p3).Size.Size_400 + Rounded
				end
			end
		end
	}
end