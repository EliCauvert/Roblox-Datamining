-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Module = {}
Module.__index = Module

function Module.__tostring(List): string
	local List1 = {}
	
	for i, Value in pairs(List) do
		table.insert(List1, string.format("%s = %s", tostring(i), (tostring(Value))))
	end
	table.sort(List1)
	
	return "<HttpResponse: " .. table.concat(List1, ", ") .. ">"
end

function Module.success(ResponseCode, ResponseBody)
	-- upvalues: Module (copy)
	return (setmetatable({ responseCode = ResponseCode, responseBody = ResponseBody }, Module))
end

function Module.error(HttpError)
	-- upvalues: Module (copy)
	return (setmetatable({ HttpError = HttpError }, Module))
end

return Module