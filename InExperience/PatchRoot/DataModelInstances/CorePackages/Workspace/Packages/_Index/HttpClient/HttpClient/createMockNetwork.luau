-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local HttpService = game:GetService("HttpService")
local _ = require(script.Parent.types)

local function noopCancel() end

local function normalizeResponse(ResponseBody)
	-- upvalues: HttpService (copy)
	return if typeof(ResponseBody) == "string" then { statusCode = 200, responseBody = ResponseBody } elseif typeof(ResponseBody) == "table" then if ResponseBody.statusCode == nil then {
		statusCode = 200,
		responseBody = HttpService:JSONEncode(ResponseBody)
	} else ResponseBody else { statusCode = 200, responseBody = nil }
end

return function(p1)
	-- upvalues: HttpService (copy), noopCancel (copy), normalizeResponse (copy)
	local p2 = p1 or {}
	local Routes = p2.routes or {}
	
	return {
		request = function(p3, Callback: (any, any) -> ())
			-- upvalues: Routes (copy), p2 (copy), HttpService (upval), noopCancel (upval), normalizeResponse (upval)
			local Respond = nil
			
			for _, Route in Routes do
				if string.find(p3.url, Route.pattern, 1, true) then
					Respond = Route.respond
					break
				end
			end
			local Respond1 = Respond or p2.fallback
			
			if Respond1 == nil then
				Callback(true, {
					statusCode = 404,
					responseBody = HttpService:JSONEncode({
						code = 5,
						message = "createMockNetwork: no route matched " .. p3.url
					})
				})
				
				return noopCancel
			end
			local Success, Result = pcall(Respond1, p3)
			
			if Success then
				Callback(true, (normalizeResponse(Result)))
			else
				Callback(false, (tostring(Result)))
			end
			return noopCancel
		end
	}
end