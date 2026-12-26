-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local DisplacedBehaviorModule = require(Foundation.Providers.ScreenRegion.DisplacedBehavior)
local RegionOrderModule = require(Foundation.Providers.ScreenRegion.RegionOrder)

return {
	[require(Foundation.Providers.ScreenRegion.ScreenRegion).Bottom] = {
		capacity = 1,
		sequential = true,
		order = RegionOrderModule.Newest,
		displaced = {
			[require(Foundation.Providers.ScreenRegion.ScreenRegionKind).FloatingBanner] = DisplacedBehaviorModule.Suspend
		}
	}
}