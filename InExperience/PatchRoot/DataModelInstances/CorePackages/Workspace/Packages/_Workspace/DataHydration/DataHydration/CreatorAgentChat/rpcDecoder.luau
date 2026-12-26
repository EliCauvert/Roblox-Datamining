-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpService = game:GetService("HttpService")
local _ = require(Parent.HttpClient)

local function tryJsonDecode(Buf) --[[ Line: 10 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: HttpService (copy)
	if Buf == nil or Buf == "" then
		return nil
	else
		local Success, Result = pcall(HttpService.JSONDecode, HttpService, if typeof(Buf) == "buffer" then buffer.tostring(Buf) else Buf)
		
		return if Success then Result else nil
	end
end

return function(Callback)
	-- upvalues: HttpService (copy), tryJsonDecode (copy)
	return function(p1)
		-- upvalues: HttpService (upval), Callback (copy), tryJsonDecode (upval)
		local ResponseBody = p1.responseBody
		local TryJsonDecodeResult = tryJsonDecode(ResponseBody)
		if typeof(TryJsonDecodeResult) == "table" and TryJsonDecodeResult.error then
			local Error = TryJsonDecodeResult.error
			
			return nil, tostring(Error.message or "JSON-RPC error"), Error.code
		elseif p1.statusCode >= 200 and p1.statusCode < 300 then
			local Result = if typeof(TryJsonDecodeResult) == "table" then TryJsonDecodeResult.result else nil
			
			if Callback == nil then
				return Result, nil, nil
			else
				local CallbackResult, CallbackResult2 = Callback(Result)
				
				return CallbackResult, CallbackResult2, nil
			end
		else
			return nil, ("CAS HTTP %d: %s"):format(p1.statusCode, if typeof(p1.responseBody) == "buffer" then buffer.tostring(p1.responseBody) else p1.responseBody or ""), nil
		end
	end
end