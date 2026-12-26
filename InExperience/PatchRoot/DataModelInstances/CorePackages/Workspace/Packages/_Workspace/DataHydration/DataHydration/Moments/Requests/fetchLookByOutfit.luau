-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpModule = require(Parent.Http)
local HttpClientModule = require(Parent.HttpClient)
local PromiseModule = require(Parent.Promise)
local FFlagMomentsRenderAvatarPostsInFeed = require(Parent.SharedFlags).FFlagMomentsRenderAvatarPostsInFeed

local function nonEmptyString(Description) --[[ Line: 76 | Recovered 4 calls inlined by the compiler ]]
	return if type(Description) == "string" and Description ~= "" then Description else nil
end

local function normalizeLookByOutfit(p1)
	-- upvalues: FFlagMomentsRenderAvatarPostsInFeed (copy), nonEmptyString (copy)
	if type(p1) ~= "table" then
		return nil, `Type table required, got {type(p1)}.`
	end
	if type(p1.look) ~= "table" then
		return {}, "look normalization failed with: \"look\" is absent or not a table"
	end
	local Look = p1.look
	local LookId = Look.lookId
	
	if type(LookId) ~= "string" then
		return nil, "look normalization failed with: required field \"lookId\" is absent or not a string"
	end
	local Copy = nil
	if FFlagMomentsRenderAvatarPostsInFeed then
		Copy = table.clone(Look)
		Copy.lookId = LookId
		Copy.outfitId = if type(Look.outfitId) == "number" then Look.outfitId else nil
		local Name = Look.name
		Copy.name = nonEmptyString(Name)
		local Description = Look.description
		Copy.description = nonEmptyString(Description)
		Copy.totalPrice = if type(Look.totalPrice) == "number" then Look.totalPrice else nil
		Copy.items = if type(Look.items) == "table" then Look.items else {}
		Copy.itemCount = #Copy.items
	else
		local Name = Look.name
		local NonEmptyStringResult = nonEmptyString(Name)
		local Description = Look.description
		Copy = {
			lookId = LookId,
			outfitId = if type(Look.outfitId) == "number" then Look.outfitId else nil,
			name = NonEmptyStringResult,
			description = nonEmptyString(Description),
			totalPrice = if type(Look.totalPrice) == "number" then Look.totalPrice else nil,
			itemCount = if type(Look.items) == "table" then #Look.items else 0
		}
	end
	return { look = Copy }, nil
end

local function isLookNotFound(p1): boolean
	-- upvalues: HttpService (copy)
	if type(p1) ~= "table" then
		return false
	end
	if p1.responseCode ~= 400 then
		return false
	end
	local ResponseBody = nil
	local Response = p1.response
	
	if type(Response) == "table" then
		ResponseBody = Response.responseBody
	elseif type(p1.errorMessage) == "string" then
		local _, EndIndex = string.find(p1.errorMessage, "^http %d+: ")
		
		if EndIndex then
			ResponseBody = string.sub(p1.errorMessage, EndIndex + 1)
		end
	end
	if type(ResponseBody) == "string" then
		local Success, Result = pcall(HttpService.JSONDecode, HttpService, ResponseBody)
		ResponseBody = if Success then Result else nil
	end
	return type(ResponseBody) == "table" and ResponseBody.errorCode == 98
end

return function(p1, p2)
	-- upvalues: HttpModule (copy), HttpClientModule (copy), normalizeLookByOutfit (copy), isLookNotFound (copy), PromiseModule (copy)
	local p3 = p2 or {}
	local FetchResult = HttpClientModule.fetch({
		method = "GET",
		analyticsKey = "look-api.get-by-outfit",
		network = p3.network,
		url = (p3.baseUrl or HttpModule.Url.APIS_URL) .. "look-api/v2/looks/by-outfit/" .. tostring(p1),
		decode = function(p4)
			-- upvalues: normalizeLookByOutfit (upval)
			local NormalizeLookByOutfitResult, _ = normalizeLookByOutfit(p4)
			
			if not NormalizeLookByOutfitResult then
				NormalizeLookByOutfitResult = {}
			end
			return NormalizeLookByOutfitResult
		end
	})
	
	return HttpClientModule.asPromise(FetchResult):catch(function(Err)
		-- upvalues: isLookNotFound (upval), PromiseModule (upval)
		if isLookNotFound(Err) then
			return {}
		else
			return PromiseModule.reject(Err)
		end
	end)
end