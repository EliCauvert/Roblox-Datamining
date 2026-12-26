-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local FFlagEnableBonusJwtInShop = require(script:FindFirstAncestor("InExperienceShop").Parent.SharedFlags).FFlagEnableBonusJwtInShop

return game:DefineFastFlag("RefetchRobuxWidgetAfterPurchase", false) and FFlagEnableBonusJwtInShop