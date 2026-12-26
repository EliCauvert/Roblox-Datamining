-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script.Parent.Types)

return function(p1)
	if typeof(p1) == "function" then
		return p1
	elseif typeof(p1) ~= "table" then
		return nil
	elseif #p1 > 0 then
		return ipairs(p1)
	else
		return pairs(p1)
	end
end