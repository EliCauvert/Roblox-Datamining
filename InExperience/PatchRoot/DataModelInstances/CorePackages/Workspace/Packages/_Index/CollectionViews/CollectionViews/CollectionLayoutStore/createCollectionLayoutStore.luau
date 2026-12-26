-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local CollectionViews = script:FindFirstAncestor("CollectionViews")
local Parent = CollectionViews.Parent
local SignalsModule = require(Parent.Signals)
local DisplayModule = require(Parent.Display)
local CollectionItemSize = require(CollectionViews.CollectionViewTypes).CollectionItemSize
local CollectionBreakpointConfigModule = require(script.Parent.CollectionBreakpointConfig)
local ResolveBreakpointFunction = CollectionBreakpointConfigModule.resolveBreakpoint
local GetItemsPerRowFunction = CollectionBreakpointConfigModule.getItemsPerRow

return function(Callback, p1)
	-- upvalues: DisplayModule (copy), SignalsModule (copy), ResolveBreakpointFunction (copy), CollectionItemSize (copy), GetItemsPerRowFunction (copy)
	local GetPlatformScaleFunction = DisplayModule.GetDisplayStore(false).getPlatformScale
	local Computed = SignalsModule.createComputed(function(p2): boolean
		-- upvalues: Callback (copy)
		return Callback(p2) > 0
	end)
	local Computed1 = if p1 then SignalsModule.createComputed(function(p2)
		-- upvalues: Callback (copy), p1 (copy)
		local CallbackResult: number = Callback(p2)
		
		if CallbackResult > 0 then
			return CallbackResult
		else
			return p1.getContainerWidth(p2)
		end
	end) else Callback
	local Computed2 = SignalsModule.createComputed(function(p2)
		-- upvalues: Computed1 (copy), GetPlatformScaleFunction (copy)
		return Computed1(p2) / GetPlatformScaleFunction(p2)
	end)
	local Computed3 = SignalsModule.createComputed(function(p2)
		-- upvalues: ResolveBreakpointFunction (upval), Computed2 (copy)
		return ResolveBreakpointFunction(Computed2(p2))
	end)
	local GetItemsPerRow = {}
	
	for _, Value in {
		CollectionItemSize.XSmall,
		CollectionItemSize.Small,
		CollectionItemSize.Medium,
		CollectionItemSize.Large,
		CollectionItemSize.XLarge
	} do
		GetItemsPerRow[Value] = SignalsModule.createComputed(function(p2)
			-- upvalues: GetItemsPerRowFunction (upval), Computed3 (copy), Value (copy)
			return GetItemsPerRowFunction(Computed3(p2), Value)
		end)
	end
	return {
		getContainerWidth = Computed1,
		getDesignSpaceContainerWidth = Computed2,
		getItemsPerRow = GetItemsPerRow,
		getNumItemsForAllCategories = SignalsModule.createComputed(function(p2)
			-- upvalues: GetItemsPerRow (copy)
			local T = {}
			
			for i, Value in GetItemsPerRow do
				T[i] = Value(p2)
			end
			return T
		end),
		getIsContainerMeasured = Computed
	}
end