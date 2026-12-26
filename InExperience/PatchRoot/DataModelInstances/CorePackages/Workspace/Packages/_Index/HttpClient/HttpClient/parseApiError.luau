-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local _ = require(script.Parent.types)

return function(p1)
	if typeof(p1) == "table" then
		local Code = p1.code
		local Message = p1.message
		
		return if typeof(Code) == "number" and typeof(Message) == "string" then { code = Code, message = Message, details = p1.details } else nil
	else
		return nil
	end
end