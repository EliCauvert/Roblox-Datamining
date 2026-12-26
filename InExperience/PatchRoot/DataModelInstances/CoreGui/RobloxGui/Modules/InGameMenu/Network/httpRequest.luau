-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local HttpService = game:GetService("HttpService")
local PromiseModule = require(script.Parent.Parent.Utility.Promise)
local Extreme = Enum.ThrottlingPriority.Extreme
local ApplicationJson = Enum.HttpContentType.ApplicationJson

return function(HttpRbxApiService)
	-- upvalues: ApplicationJson (copy), Extreme (copy), PromiseModule (copy), HttpService (copy)
	local function doHttpPost(ApiUrl, p1) --[[ Line: 11 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: ApplicationJson (upval), Extreme (upval), HttpRbxApiService (copy)
		assert(p1.postBody, "Expected a postBody to be specified with this request")
		assert(type(p1.postBody) == "string", "Expected postBody to be a string")
		
		if not p1.contentType then
			p1.contentType = ApplicationJson
		end
		if not p1.throttlingPriority then
			p1.throttlingPriority = Extreme
		end
		return function()
			-- upvalues: HttpRbxApiService (upval), ApiUrl (copy), p1 (copy)
			return HttpRbxApiService:PostAsyncFullUrl(ApiUrl, p1.postBody, p1.throttlingPriority, p1.contentType)
		end
	end
	
	local function doHttpGet(p1)
		-- upvalues: HttpRbxApiService (copy), Extreme (upval)
		return function()
			-- upvalues: HttpRbxApiService (upval), p1 (copy), Extreme (upval)
			return HttpRbxApiService:GetAsyncFullUrl(p1, Extreme)
		end
	end
	
	return function(ApiUrl, Text: string, p1)
		-- upvalues: ApplicationJson (upval), Extreme (upval), HttpRbxApiService (copy), PromiseModule (upval), HttpService (upval), doHttpPost (copy)
		assert(type(ApiUrl) == "string", "Expected url to be a string")
		assert(type(Text) == "string", "Expected requestMethod to be a string")
		assert(not p1 or type(p1) == "table", "Expected options to be a table")
		local Uppered = string.upper(Text)
		local v1: (() -> any)? = nil
		
		if Uppered == "POST" then
			v1 = doHttpPost(ApiUrl, p1)
		elseif Uppered == "GET" then
			v1 = function()
				-- upvalues: HttpRbxApiService (upval), ApiUrl (copy), Extreme (upval)
				return HttpRbxApiService:GetAsyncFullUrl(ApiUrl, Extreme)
			end
		else
			error(string.format("Unsupported requestMethod : %s", Uppered or "nil"))
		end
		return PromiseModule.new(function(Callback1, Callback: () -> ())
			-- upvalues: v1 (ref), HttpService (upval)
			if v1 then
				coroutine.wrap(function()
					-- upvalues: v1 (upval), HttpService (upval), Callback1 (copy), Callback (copy)
					local Success, Result = pcall(v1)
					
					if not Success then
						Callback(Result)
						
						return
					end
					local Success1, Result1 = pcall(function()
						-- upvalues: HttpService (upval), Result (copy)
						return HttpService:JSONDecode(Result)
					end)
					
					if Success1 then
						Callback1({ responseBody = Result1 })
					else
						Callback(Result1)
					end
				end)()
			else
				Callback()
			end
		end)
	end
end