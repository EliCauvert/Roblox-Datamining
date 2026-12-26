-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local CollectionViews = script:FindFirstAncestor("CollectionViews")
local ReactModule = require(CollectionViews.Parent.React)
local CollectionItemSize = require(CollectionViews.CollectionViewTypes).CollectionItemSize
local UseCollectionLayoutParamsComputedModule = require(CollectionViews.useCollectionLayoutParamsComputed)

return function(p1, p2)
	-- upvalues: UseCollectionLayoutParamsComputedModule (copy), ReactModule (copy), CollectionItemSize (copy)
	local UseCollectionLayoutParamsComputedModuleResult = UseCollectionLayoutParamsComputedModule(p1, p2)
	
	return (ReactModule.useMemo(function()
		-- upvalues: CollectionItemSize (upval), UseCollectionLayoutParamsComputedModuleResult (copy)
		local T = {}
		
		for _, Value in CollectionItemSize do
			T[Value] = UseCollectionLayoutParamsComputedModuleResult(Value)
		end
		return T
	end, { UseCollectionLayoutParamsComputedModuleResult }))
end