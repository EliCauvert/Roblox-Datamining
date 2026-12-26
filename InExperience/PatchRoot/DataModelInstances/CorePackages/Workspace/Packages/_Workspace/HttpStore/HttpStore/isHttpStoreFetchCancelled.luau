-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local HttpResponseStatus = require(script.Parent.Parent.InternalHttpStore).HttpResponseStatus

return function(p1): boolean
	-- upvalues: HttpResponseStatus (copy)
	if p1.status ~= HttpResponseStatus.Failed then
		return false
	elseif p1.cancelled == true then
		return true
	else
		local Response = p1.response
		
		return Response and Response.HttpError == Enum.HttpError.Aborted or false
	end
end