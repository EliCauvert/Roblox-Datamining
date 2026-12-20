local Parent = script:FindFirstAncestor("PageRuntime").Parent
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local SignalsModule = require(Parent.Signals)
local ComputeChromeDisplacementModule = require(script.Parent.computeChromeDisplacement)

return {
	createChromeClearance = function(p1)
		-- upvalues: CreateChromeLayoutStoreModule (copy), SignalsModule (copy), ComputeChromeDisplacementModule (copy)
		local P0 = p1 or CreateChromeLayoutStoreModule()
		local GetHeightFunction = P0.getHeight
		local Computed = SignalsModule.createComputed(function(p2)
			-- upvalues: P0 (copy), GetHeightFunction (copy)
			local ScrollAwayHeight = P0.getScrollAwayHeight(p2)
			
			return if ScrollAwayHeight == nil then GetHeightFunction(p2) else ScrollAwayHeight
		end)
		local Computed1 = SignalsModule.createComputed(function(p2): boolean
			-- upvalues: P0 (copy), GetHeightFunction (copy)
			return P0.getLiveHeight(p2) ~= nil and GetHeightFunction(p2) > 0
		end)
		
		return {
			getHeight = GetHeightFunction,
			getTravel = Computed,
			getIsLive = Computed1,
			getDisplacement = SignalsModule.createComputed(function(p2)
				-- upvalues: P0 (copy), Computed1 (copy), ComputeChromeDisplacementModule (upval), GetHeightFunction (copy), Computed (copy)
				local LiveHeight = P0.getLiveHeight(p2)
				
				return if LiveHeight == nil or not Computed1(p2) then 0 else ComputeChromeDisplacementModule(LiveHeight, GetHeightFunction(p2), Computed(p2))
			end),
			getBottomInset = P0.getBottomInset
		}
	end
}