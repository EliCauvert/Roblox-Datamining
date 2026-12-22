local Parent = script.Parent.Parent
local ParentModule = require(script.Parent)
local ObjectModule = require(Parent.Object)
local InstanceofModule = require(Parent.instanceof)
local _ = require(Parent.types)

return function(p1)
	-- upvalues: InstanceofModule (copy), ParentModule (copy), ObjectModule (copy)
	return InstanceofModule(p1, ParentModule) and p1 or ParentModule.new(ObjectModule.entries(p1))
end