-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FFlagSocialEnableProfileInspectAndBuyModule = require(script.Parent.FFlagSocialEnableProfileInspectAndBuy)
local FFlagProfileInspectAvatarSpinModule = require(script.Parent.FFlagProfileInspectAvatarSpin)

return game:DefineFastFlag("ProfileInspectAvatarSlideIn", false) and (FFlagProfileInspectAvatarSpinModule and FFlagSocialEnableProfileInspectAndBuyModule)