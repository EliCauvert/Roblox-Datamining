-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Dev = _G.__DEV__
local Parent = script.Parent
local Parent1 = Parent.Parent.Parent
local FlatModule = require(Parent.flat)
local MapModule = require(Parent.map)
local _ = require(Parent1.ES7Types)

return function(p1, p2, p3)
	-- upvalues: Dev (copy), FlatModule (copy), MapModule (copy)
	if Dev then
		if typeof(p1) ~= "table" then
			error(string.format("Array.flatMap called on %s", (typeof(p1))))
		end
		if typeof(p2) ~= "function" then
			error("callback is not a function")
		end
	end
	return FlatModule(MapModule(p1, p2, p3))
end