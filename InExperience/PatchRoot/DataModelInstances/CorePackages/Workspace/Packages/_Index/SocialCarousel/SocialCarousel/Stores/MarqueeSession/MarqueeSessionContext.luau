-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local ReactModule = require(script:FindFirstAncestor("SocialCarousel").Parent.React)
local _ = require(script.Parent.createMarqueeSessionStore)

return { MarqueeSessionContext = ReactModule.createContext(nil) }