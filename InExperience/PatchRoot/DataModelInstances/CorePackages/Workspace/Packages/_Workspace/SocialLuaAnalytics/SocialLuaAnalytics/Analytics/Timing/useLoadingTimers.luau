-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ReactModule = require(script:FindFirstAncestor("SocialLuaAnalytics").Parent.React)
local TimersModule = require(script.Parent.Timers)
local _ = require(script.Parent.SimpleTimer)

return function(p1)
	-- upvalues: ReactModule (copy), TimersModule (copy)
	return ReactModule.useRef(TimersModule(p1)).current
end