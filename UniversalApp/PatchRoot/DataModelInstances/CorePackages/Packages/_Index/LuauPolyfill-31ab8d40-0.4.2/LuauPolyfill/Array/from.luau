local Parent = script.Parent
local Parent1 = Parent.Parent
local IsArrayModule = require(Parent.isArray)
local InstanceofModule = require(Parent1.instanceof)
local SetModule = require(Parent1.Set)
local MapModule = require(Parent1.Map)
local FromStringModule = require(script.fromString)
local FromSetModule = require(script.fromSet)
local FromMapModule = require(script.fromMap)
local FromArrayModule = require(script.fromArray)
local _ = require(Parent1.types)

return function(p1, p2, p3)
	-- upvalues: IsArrayModule (copy), FromArrayModule (copy), InstanceofModule (copy), SetModule (copy), FromSetModule (copy), MapModule (copy), FromMapModule (copy), FromStringModule (copy)
	if p1 == nil then
		error("cannot create array from a nil value")
	end
	local ValueType = typeof(p1)
	
	return if ValueType == "table" and IsArrayModule(p1) then FromArrayModule(p1, p2, p3) elseif InstanceofModule(p1, SetModule) then FromSetModule(p1, p2, p3) elseif InstanceofModule(p1, MapModule) then FromMapModule(p1, p2, p3) elseif ValueType == "string" then FromStringModule(p1, p2, p3) else {}
end