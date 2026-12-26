-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local HttpService = game:GetService("HttpService")
local _ = require(script.Parent.types)

local function toLowerKeyedHeaders(Headers)
	if typeof(Headers) ~= "table" then
		return nil
	end
	local T = {}
	
	for i, Header in Headers do
		T[tostring(i):lower()] = tostring(Header)
	end
	return T
end

return function()
	-- upvalues: HttpService (copy), toLowerKeyedHeaders (copy)
	return {
		request = function(p1, Callback)
			-- upvalues: HttpService (upval), toLowerKeyedHeaders (upval)
			assert(p1.onMessage == nil, "createRequestAsyncNetwork does not support onMessage; use createRequestInternalNetwork")
			local Flag = false
			task.spawn(function()
				-- upvalues: HttpService (upval), p1 (copy), Flag (ref), Callback (copy), toLowerKeyedHeaders (upval)
				local Success, Result = pcall(function()
					-- upvalues: HttpService (upval), p1 (upval)
					return HttpService:RequestAsync({
						Url = p1.url,
						Method = p1.method,
						Headers = p1.headers,
						Body = p1.body
					})
				end)
				
				if Flag then return end
				Flag = true
				
				if Success then
					Callback(true, {
						statusCode = tonumber(Result.StatusCode) or 0,
						responseBody = Result.Body,
						headers = toLowerKeyedHeaders(Result.Headers)
					})
				else
					Callback(false, (tostring(Result)))
				end
			end)
			
			return function()
				-- upvalues: Flag (ref)
				Flag = true
			end
		end
	}
end