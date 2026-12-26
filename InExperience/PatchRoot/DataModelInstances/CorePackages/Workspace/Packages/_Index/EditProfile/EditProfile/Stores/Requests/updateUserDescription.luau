-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local HttpModule = require(Parent.Http)
local HttpRequestModule = require(Parent.HttpRequest)
local PromiseModule = require(Parent.Promise)
local EnumsModule = require(EditProfile.Common.Enums)
local HttpService = game:GetService("HttpService")
local Url = HttpModule.Url
local ConfigResult = HttpRequestModule.config({
	requestFunction = function(p1, p2, p3)
		-- upvalues: HttpRequestModule (copy)
		return HttpRequestModule.requestFunctions.RequestInternal(p1, p2, p3)
	end
})

return function(Description)
	-- upvalues: Url (copy), ConfigResult (copy), EnumsModule (copy), HttpService (copy), PromiseModule (copy)
	return ConfigResult(string.format("%s/description", Url.USERS_URL), EnumsModule.RequestMethods.POST, {
		postBody = HttpService:JSONEncode({ description = Description })
	}):andThen(function(Result)
		-- upvalues: Description (copy)
		return Result.responseBody and Result.responseBody.description or Description
	end):catch(function(Err)
		-- upvalues: HttpService (upval), PromiseModule (upval)
		if not Err then
			return PromiseModule.reject(Err)
		end
		local Data = { statusCode = Err.StatusCode, errors = {} }
		
		if Err.Body then
			local Success, Result = pcall(function()
				-- upvalues: HttpService (upval), Err (copy)
				return HttpService:JSONDecode(Err.Body)
			end)
			
			if Success and Result and Result.errors then
				Data.errors = Result.errors
			end
		end
		return PromiseModule.reject(Data)
	end)
end