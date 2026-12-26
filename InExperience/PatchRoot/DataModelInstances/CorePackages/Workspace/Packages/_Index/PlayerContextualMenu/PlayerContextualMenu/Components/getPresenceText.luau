-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script.Parent.Types)

return function(p1)
	return if p1 then if p1.status == "InGame" or p1.status == "InStudio" then p1.locationString elseif p1.status == "Online" then "Online" else "Offline" else ""
end