local Parent = script.Parent.Parent
local Error = require(Parent.JestTypes).Error
local ChalkLuaModule = require(Parent.ChalkLua)
local self = setmetatable({}, { __index = Error })
self.__index = self

function self.new(p1, Text, Text1)
	-- upvalues: Error (copy), ChalkLuaModule (copy)
	local NewError = Error.new()
	NewError.name = ""
	NewError.message = ChalkLuaModule.red(ChalkLuaModule.bold(p1) .. ":\n\n" .. Text .. (if Text1 then "\n\n" .. Text1 else "\n"))
	
	return NewError
end

return { ValidationError = self }