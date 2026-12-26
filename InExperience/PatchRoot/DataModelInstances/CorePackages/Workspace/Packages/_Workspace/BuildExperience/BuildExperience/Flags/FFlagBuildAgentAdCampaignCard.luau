-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local FFlagEnablePaidAdsModule = require(script.Parent.FFlagEnablePaidAds)

return require(Parent.SharedFlags).FFlagBuildAgentAdCampaignCard and FFlagEnablePaidAdsModule