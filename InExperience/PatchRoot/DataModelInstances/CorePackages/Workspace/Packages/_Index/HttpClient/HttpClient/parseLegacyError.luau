-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local _ = require(script.Parent.types)

return function(p1)
	if typeof(p1) ~= "table" or typeof(p1.errors) ~= "table" then
		return nil
	end
	local Errors = {}
	
	for _, Error in p1.errors do
		if typeof(Error) == "table" and typeof(Error.code) == "number" and typeof(Error.message) == "string" then
			table.insert(Errors, {
				code = Error.code,
				message = Error.message,
				userFacingMessage = Error.userFacingMessage,
				field = Error.field
			})
		end
	end
	return if #Errors == 0 then nil else { errors = Errors }
end