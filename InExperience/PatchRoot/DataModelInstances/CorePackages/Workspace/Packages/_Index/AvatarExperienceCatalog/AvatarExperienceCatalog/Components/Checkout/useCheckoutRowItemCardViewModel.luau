local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local ReactModule = require(Parent.React)
local SharedFlagsModule = require(Parent.SharedFlags)
local _ = require(AvatarExperienceCatalog.Stores.createAXShoppingCartStore)
local FFlagAXMISWithBlackbird = SharedFlagsModule.FFlagAXMISWithBlackbird

return function(p1)
	-- upvalues: ReactModule (copy), FFlagAXMISWithBlackbird (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		-- upvalues: p1 (copy)
		if p1.timedOptions then
			for _, timedOption in p1.timedOptions do
				if timedOption.selected then
					return timedOption.price
				end
			end
		end
		return nil
	end)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseStateResult2 (copy), FFlagAXMISWithBlackbird (upval)
		if p1.selectedTimedOptionIndexInReducer == nil then
			if FFlagAXMISWithBlackbird and p1.timedOptions then
				for _, timedOption in p1.timedOptions do
					if timedOption.selected then
						UseStateResult2(timedOption.price)
						break
					end
				end
			end
		else
			local TimedOption = p1.timedOptions and p1.timedOptions[p1.selectedTimedOptionIndexInReducer]
			
			if TimedOption then
				UseStateResult2(TimedOption.price)
				
				return
			end
		end
	end, {
		p1.selectedTimedOptionIndexInReducer,
		if FFlagAXMISWithBlackbird then p1.timedOptions else nil
	})
	
	return {
		selectedTimedOptionPrice = UseStateResult,
		setSelectedTimedOptionPrice = UseStateResult2
	}
end