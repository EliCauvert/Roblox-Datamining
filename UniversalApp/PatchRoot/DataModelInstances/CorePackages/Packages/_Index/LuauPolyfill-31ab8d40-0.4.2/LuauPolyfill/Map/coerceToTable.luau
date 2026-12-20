local Parent = script.Parent.Parent
local ParentModule = require(script.Parent)
local InstanceofModule = require(Parent.instanceof)
local ReduceModule = require(Parent.Array.reduce)
local _ = require(Parent.types)

return function(p1)
	-- upvalues: InstanceofModule (copy), ParentModule (copy), ReduceModule (copy)
	return if InstanceofModule(p1, ParentModule) then ReduceModule(p1:entries(), function(p2, Entry)
		p2[Entry[1]] = Entry[2]
		
		return p2
	end, {}) else p1
end