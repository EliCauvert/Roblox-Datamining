-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp").Parent
local FFlagTTOnboardingSheetModule = require(script.Parent.FFlagTTOnboardingSheet)
local FFlagAppIaHomeShowCampaignTab = require(Parent.SharedFlags).FFlagAppIaHomeShowCampaignTab

return game:DefineFastFlag("ClaimSheetWaitForCampaignStrings", false) and (FFlagTTOnboardingSheetModule and FFlagAppIaHomeShowCampaignTab)