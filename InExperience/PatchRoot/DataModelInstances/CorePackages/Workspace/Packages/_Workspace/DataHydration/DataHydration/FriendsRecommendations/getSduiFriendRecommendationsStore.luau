-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local SignalsModule = require(Parent.Signals)
local FFlagPymkCarouselExtendProps = require(Parent.SharedFlags).FFlagPymkCarouselExtendProps
local Computed = SignalsModule.createComputed((require(script.Parent.createSduiFriendRecommendationsStore)))

return if FFlagPymkCarouselExtendProps then nil else function()
	-- upvalues: Computed (copy)
	return Computed(false)
end