-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FFlagBuildAdUpsellModule = require(script.Parent.FFlagBuildAdUpsell)
local FFlagEnableBuildAdPromotionModule = require(script.Parent.FFlagEnableBuildAdPromotion)

return game:DefineFastFlag("EnablePaidAds4", false) and (FFlagBuildAdUpsellModule and FFlagEnableBuildAdPromotionModule)