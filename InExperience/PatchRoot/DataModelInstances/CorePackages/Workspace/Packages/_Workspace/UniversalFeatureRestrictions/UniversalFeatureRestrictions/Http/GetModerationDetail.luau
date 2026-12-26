-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local UniversalFeatureRestrictions = script:FindFirstAncestor("UniversalFeatureRestrictions")
local Parent = UniversalFeatureRestrictions.Parent
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local PromiseModule = require(Parent.Promise)
local BuildQueryStringModule = require(UniversalFeatureRestrictions.Utils.buildQueryString)

return function(p1)
	-- upvalues: UrlBuilder (copy), BuildQueryStringModule (copy), PromiseModule (copy), HttpRbxApiService (copy), HttpService (copy)
	local Text = UrlBuilder.usermoderation.moderationDetail() .. BuildQueryStringModule(p1)
	
	return PromiseModule.new(function(Callback1, Callback)
		-- upvalues: HttpRbxApiService (upval), Text (copy), HttpService (upval)
		task.defer(function()
			-- upvalues: HttpRbxApiService (upval), Text (upval), HttpService (upval), Callback1 (copy), Callback (copy)
			local Success, Result = pcall(function()
				-- upvalues: HttpRbxApiService (upval), Text (upval)
				return HttpRbxApiService:GetAsyncFullUrl(Text, Enum.ThrottlingPriority.Default)
			end)
			
			if not Success then
				Callback({ error = "HTTP request failed", details = Result })
				
				return
			end
			local Success1, Result1 = pcall(function()
				-- upvalues: HttpService (upval), Result (copy)
				return HttpService:JSONDecode(Result)
			end)
			
			if Success1 then
				Callback1(Result1)
			else
				Callback({
					error = "Failed to parse JSON response",
					details = Result1
				})
			end
		end)
	end)
end