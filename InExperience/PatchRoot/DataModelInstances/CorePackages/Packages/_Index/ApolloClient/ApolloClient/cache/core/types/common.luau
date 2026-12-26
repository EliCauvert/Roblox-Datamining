-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent.Parent.Parent.Parent
local Parent1 = Parent.Parent
local Error = require(Parent1.LuauPolyfill).Error
local _ = require(Parent1.GraphQL)
local _ = require(Parent.utilities.graphql.types)
local Meta = setmetatable({}, { __index = Error })
Meta.__index = Meta

function Meta.new(Message, Path, Query, Variables)
	-- upvalues: Error (copy), Meta (copy)
	local NewError = Error.new(Message)
	NewError.message = Message
	NewError.path = Path
	NewError.query = Query
	NewError.variables = Variables
	
	return (setmetatable(NewError, Meta))
end

return { MissingFieldError = Meta }