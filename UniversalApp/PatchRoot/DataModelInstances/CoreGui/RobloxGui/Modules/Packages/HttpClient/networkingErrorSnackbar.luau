local _ = script:FindFirstAncestor("HttpClient").Parent
local CodecsModule = require(script.Parent.codecs)
local Frozen = table.freeze({
	[Enum.HttpError.DnsResolve] = true,
	[Enum.HttpError.ConnectFail] = true,
	[Enum.HttpError.NetFail] = true,
	[Enum.HttpError.SslConnectFail] = true
})
local config = {
	[400] = "Feature.Toast.NetworkingError.SomethingIsWrong",
	[401] = "Feature.Toast.NetworkingError.Unauthorized",
	[403] = "Feature.Toast.NetworkingError.Forbidden",
	[404] = "Feature.Toast.NetworkingError.NotFound",
	[408] = "Feature.Toast.NetworkingError.Timeout",
	[429] = "Feature.Toast.NetworkingError.TooManyRequests",
	[500] = "Feature.Toast.NetworkingError.SomethingIsWrong",
	[501] = "Feature.Toast.NetworkingError.SomethingIsWrong",
	[502] = "Feature.Toast.NetworkingError.SomethingIsWrong",
	[503] = "Feature.Toast.NetworkingError.ServiceUnavailable",
	[504] = "Feature.Toast.NetworkingError.Timeout"
}

local function userFacingMessage(Response)
	-- upvalues: CodecsModule (copy)
	if Response == nil then
		return nil
	end
	local ResponseBody = Response.responseBody
	
	if typeof(ResponseBody) ~= "string" then
		return nil
	end
	local TryJsonDecodeResult = CodecsModule.tryJsonDecode(ResponseBody)
	
	if typeof(TryJsonDecodeResult) ~= "table" then
		return nil
	end
	local Errors = TryJsonDecodeResult.errors
	
	if typeof(Errors) ~= "table" then
		return nil
	end
	local UserFacingMessage = nil
	for _, _error in ipairs(Errors) do
		if typeof(_error) == "table" then
			UserFacingMessage = _error.userFacingMessage
			
			if typeof(UserFacingMessage) == "string" then
				return UserFacingMessage
			end
		end
	end
	return nil
end

return function(p1)
	-- upvalues: userFacingMessage (copy), Frozen (copy), config (copy)
	local v1 = if typeof(p1) == "table" then p1 else nil
	local Response = if v1 == nil then nil else v1.response
	local UserFacingMessageResult = userFacingMessage(Response)
	
	if UserFacingMessageResult ~= nil then
		return { isLocalized = true, title = UserFacingMessageResult }
	end
	local HttpError = if v1 == nil or v1.httpError == nil then if Response == nil then nil else Response.httpError else v1.httpError
	
	if HttpError ~= nil and Frozen[HttpError] then
		return { title = "Feature.Toast.NetworkingError.UnableToConnect" }
	elseif HttpError == Enum.HttpError.TimedOut then
		return { title = "Feature.Toast.NetworkingError.Timeout" }
	elseif HttpError == Enum.HttpError.Aborted then
		return nil
	else
		local StatusCode = if Response == nil or HttpError ~= nil and HttpError ~= Enum.HttpError.OK then nil else Response.statusCode
		
		return {
			title = typeof(StatusCode) == "number" and config[StatusCode] or "Feature.Toast.NetworkingError.SomethingIsWrong"
		}
	end
end