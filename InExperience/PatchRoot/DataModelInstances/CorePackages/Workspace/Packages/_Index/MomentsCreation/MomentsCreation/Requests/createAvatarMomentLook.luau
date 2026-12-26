-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("MomentsCreation").Parent
local HttpModule = require(Parent.Http)
local HttpClientModule = require(Parent.HttpClient)
local FFlagMomentsAvatarLookPublishErrors = require(Parent.SharedFlags).FFlagMomentsAvatarLookPublishErrors
local Text = HttpModule.Url.APIS_URL .. "look-api/v1/avatar-moments/create"

local function bodyToString(Buf)
	if typeof(Buf) == "string" then
		return Buf
	elseif typeof(Buf) == "buffer" then
		return buffer.tostring(Buf)
	else
		return ""
	end
end

return function(Body, p1)
	-- upvalues: HttpClientModule (copy), Text (copy), HttpService (copy), FFlagMomentsAvatarLookPublishErrors (copy)
	local Request = HttpClientModule.createRequest({
		method = "POST",
		analyticsKey = "moments-creation.create-avatar-moment-look",
		networkImpl = if p1 and p1.network then p1.network else HttpClientModule.createRequestInternalNetwork(),
		url = Text,
		headers = { ["Content-Type"] = "application/json" },
		body = Body,
		decode = function(p2)
			-- upvalues: HttpService (upval), FFlagMomentsAvatarLookPublishErrors (upval)
			local ResponseBody = p2.responseBody
			local ResponseBody1 = if typeof(ResponseBody) == "string" then ResponseBody elseif typeof(ResponseBody) == "buffer" then buffer.tostring(ResponseBody) else ""
			local OutfitId = nil
			local ErrorCode = nil
			local Success, Result = pcall(HttpService.JSONDecode, HttpService, ResponseBody1)
			
			if Success and type(Result) == "table" then
				if type(Result.outfitId) == "number" then
					OutfitId = Result.outfitId
				end
				if FFlagMomentsAvatarLookPublishErrors and type(Result.errorCode) == "number" then
					ErrorCode = Result.errorCode
				end
			end
			return {
				statusCode = p2.statusCode,
				outfitId = OutfitId,
				errorCode = ErrorCode
			}
		end
	})
	
	return HttpClientModule.asPromise(Request)
end