-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FFlagBuyRobuxLatencyIxpEnabledModule = require(script.Parent.FFlagBuyRobuxLatencyIxpEnabled)
local EnableBuyRobuxNewRouting3 = game:DefineFastFlag("EnableBuyRobuxNewRouting3", false)

return if game:DefineFastFlag("EnableBuyRobuxNewRouting2", false) then FFlagBuyRobuxLatencyIxpEnabledModule else EnableBuyRobuxNewRouting3 and FFlagBuyRobuxLatencyIxpEnabledModule