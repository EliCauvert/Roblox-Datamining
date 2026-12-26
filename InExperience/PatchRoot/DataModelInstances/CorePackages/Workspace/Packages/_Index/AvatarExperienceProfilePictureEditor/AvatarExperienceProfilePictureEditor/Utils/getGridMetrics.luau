-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Config = { minimumItemsPerRow = 4, minimumItemWidth = 140 }
local CustomMetricsGetter = require(script:FindFirstAncestor("AvatarExperienceProfilePictureEditor").Parent.UIBlox).App.Grid.GridMetrics.makeCustomMetricsGetter(Config)

return function(p1)
	-- upvalues: Config (copy), CustomMetricsGetter (copy)
	local Largest = math.max(0, math.max(0, p1.containerWidth - p1.horizontalPadding * 2) - p1.strokeInset * 2)
	
	if Largest <= 0 then
		return {
			itemsPerRow = Config.minimumItemsPerRow,
			itemWidth = p1.minTileSize
		}
	else
		local CustomMetricsGetterResult = CustomMetricsGetter(Largest, p1.gap)
		
		return if CustomMetricsGetterResult.itemWidth < Config.minimumItemWidth then {
			itemsPerRow = CustomMetricsGetterResult.itemsPerRow,
			itemWidth = Config.minimumItemWidth
		} else CustomMetricsGetterResult
	end
end