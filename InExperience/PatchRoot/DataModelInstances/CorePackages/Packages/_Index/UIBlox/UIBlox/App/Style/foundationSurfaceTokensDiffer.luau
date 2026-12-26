-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(script.Parent.StyleTypes)

return function(p1, p2): boolean
	return p1 ~= nil and p2 ~= nil and (p1.Color.Surface.Surface_0.Color3 ~= p2.Color.Surface.Surface_0.Color3 or (p1.Color.Surface.Surface_100.Color3 ~= p2.Color.Surface.Surface_100.Color3 or p1.Color.Surface.Surface_200.Color3 ~= p2.Color.Surface.Surface_200.Color3) or p1.Color.Surface.Surface_300.Color3 ~= p2.Color.Surface.Surface_300.Color3)
end