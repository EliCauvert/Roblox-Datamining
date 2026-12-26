-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local HttpService = game:GetService("HttpService")
local HttpClientModule = require(script:FindFirstAncestor("Gifting").Parent.HttpClient)

return function(p1)
	-- upvalues: HttpClientModule (copy), HttpService (copy)
	local p2 = p1 or {}
	local v1 = nil
	local Count = 0
	
	return {
		network = HttpClientModule.createMockNetwork({
			fallback = function(p3)
				-- upvalues: v1 (ref), Count (ref), p2 (copy), HttpService (upval)
				v1 = p3
				Count += 1
				
				return if p2.statusCode == nil then p2.responseBody or {} else {
					statusCode = p2.statusCode,
					responseBody = HttpService:JSONEncode(p2.responseBody or {})
				}
			end
		}),
		getLastRequest = function()
			-- upvalues: v1 (ref)
			return v1
		end,
		getLastBody = function()
			-- upvalues: v1 (ref), HttpService (upval)
			local v2 = v1
			
			if v2 == nil or v2.body == nil then
				return nil
			else
				return HttpService:JSONDecode(v2.body)
			end
		end,
		getRequestCount = function()
			-- upvalues: Count (ref)
			return Count
		end
	}
end