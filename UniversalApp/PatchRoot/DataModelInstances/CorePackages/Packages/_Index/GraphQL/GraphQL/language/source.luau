-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script.Parent.Parent
local InspectFunction = require(Parent.jsutils.inspect).inspect
local DevAssertFunction = require(Parent.jsutils.devAssert).devAssert
local InstanceOfModule = require(Parent.jsutils.instanceOf)
local Module = {}
Module.__index = Module

function Module.new(Body, p1, p2)
	-- upvalues: DevAssertFunction (copy), InspectFunction (copy), Module (copy)
	local p3 = p1 or "GraphQL request"
	local p4 = p2 or { line = 1, column = 1 }
	DevAssertFunction(typeof(Body) == "string", "Body must be a string. Received: " .. InspectFunction(Body) .. ".")
	local Data = { body = Body, name = p3, locationOffset = p4 }
	DevAssertFunction(Data.locationOffset.line > 0, "line in locationOffset is 1-indexed and must be positive.")
	DevAssertFunction(Data.locationOffset.column > 0, "column in locationOffset is 1-indexed and must be positive.")
	
	return (setmetatable(Data, Module))
end

function Module:__tostring(): string
	return "{table Source}"
end

function isSource(p1)
	-- upvalues: InstanceOfModule (copy), Module (copy)
	return InstanceOfModule(p1, Module)
end

return { Source = Module, isSource = isSource }