-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local Parent2 = Parent1.Parent
local MapModule = require(Parent.Map)
local InstanceOfModule = require(Parent2.InstanceOf)
local ReduceModule = require(Parent1.Array.reduce)
local _ = require(Parent2.ES7Types)

return function(p1)
	-- upvalues: InstanceOfModule (copy), MapModule (copy), ReduceModule (copy)
	if InstanceOfModule(p1, MapModule) then
		return ReduceModule(p1:entries(), function(p2, Entry)
			p2[Entry[1]] = Entry[2]
			
			return p2
		end, {})
	else
		return p1
	end
end