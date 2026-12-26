-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local FFlagAppChatResolveShareLinkV2Module = require(script.Parent.FFlagAppChatResolveShareLinkV2)
local FFlagEnablePlusReferralLandingSheet = require(Parent.SharedFlags).FFlagEnablePlusReferralLandingSheet

return game:DefineFastFlag("AppChatPlusReferralAssetCard", false) and (FFlagAppChatResolveShareLinkV2Module and FFlagEnablePlusReferralLandingSheet)