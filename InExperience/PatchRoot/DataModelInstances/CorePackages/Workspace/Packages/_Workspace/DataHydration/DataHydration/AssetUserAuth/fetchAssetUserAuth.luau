-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.8ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpService = game:GetService("HttpService")
local HttpClientModule = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local WithCsrfRetryModule = require(DataHydration.withCsrfRetry)
local _ = require(script.Parent.AssetUserAuthStoreTypes)
local FetchFunction = HttpClientModule.fetch
local AsPromiseFunction = HttpClientModule.asPromise

local function resolveBase(p1)
	-- upvalues: UrlBase (copy)
	local p2 = p1 or {}
	
	return p2.network, p2.baseUrl or UrlBase.APIS
end

local function resolveMutatingNetwork(p1) --[[ Line: 32 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: WithCsrfRetryModule (copy), HttpClientModule (copy)
	return (p1 or {}).network or WithCsrfRetryModule(HttpClientModule.createRequestInternalNetwork())
end

local function buildMultipartBody(Json, Text, p1): string --[[ Line: 37 | Recovered 1 call inlined by the compiler ]]
	local Text1 = (((("" .. "--" .. "-------PublishServiceCreateAsset" .. "\r\n") .. "Content-Disposition: form-data; name=\"request\"" .. "\r\n") .. "Content-Type: application/json" .. "\r\n") .. "\r\n") .. Json .. "\r\n"
	
	if Text then
		Text1 = ((((Text1 .. "--" .. "-------PublishServiceCreateAsset" .. "\r\n") .. "Content-Disposition: form-data; name=\"fileContent\"; filename=\"contentToUpload\"" .. "\r\n") .. "Content-Type: " .. (p1 or "application/octet-stream") .. "\r\n") .. "\r\n") .. Text .. "\r\n"
	end
	return Text1 .. "--" .. "-------PublishServiceCreateAsset" .. "--" .. "\r\n"
end

local CreateRequestFunction = HttpClientModule.createRequest
local EncodeRawFunction = HttpClientModule.encodeRaw
local DecodeJsonFunction = HttpClientModule.decodeJson

local function multipartRequest(NetworkImpl, Method, UpdateMaskName, Body, AnalyticsKey)
	-- upvalues: CreateRequestFunction (copy), EncodeRawFunction (copy), DecodeJsonFunction (copy), AsPromiseFunction (copy)
	return AsPromiseFunction((CreateRequestFunction({
		networkImpl = NetworkImpl,
		method = Method,
		url = UpdateMaskName,
		body = Body,
		headers = {},
		encode = EncodeRawFunction("multipart/form-data; boundary=-------PublishServiceCreateAsset"),
		decode = DecodeJsonFunction(function(p1)
			return p1
		end),
		analyticsKey = AnalyticsKey
	})))
end

return {
	patchAssetIcon = function(p1, Body, p2)
		-- upvalues: UrlBase (copy), FetchFunction (copy), WithCsrfRetryModule (copy), HttpClientModule (copy), AsPromiseFunction (copy), resolveMutatingNetwork (copy)
		local p3 = p2 or {}
		local _ = p3.network
		
		return AsPromiseFunction((FetchFunction({
			method = "PATCH",
			analyticsKey = "asset-user-auth.patch-icon",
			network = resolveMutatingNetwork(p2),
			url = ("%s/assets/user-auth/v1/assets/%s?updateMask=icon"):format(p3.baseUrl or UrlBase.APIS, p1),
			body = Body,
			decode = function(p4)
				return p4
			end
		})))
	end,
	updateIcon = function(p1, p2, p3)
		-- upvalues: UrlBase (copy), HttpService (copy), multipartRequest (copy), WithCsrfRetryModule (copy), HttpClientModule (copy), resolveMutatingNetwork (copy)
		local p4 = p3 or {}
		local _ = p4.network
		local UpdateMaskName: string = ("%s/assets/user-auth/v1/assets/%s?updateMask=icon"):format(p4.baseUrl or UrlBase.APIS, p1)
		local Text = ((((("" .. "--" .. "-------PublishServiceCreateAsset" .. "\r\n") .. "Content-Disposition: form-data; name=\"request\"" .. "\r\n") .. "Content-Type: application/json" .. "\r\n") .. "\r\n") .. HttpService:JSONEncode({ assetId = tonumber(p1), icon = `assets/{p2}` }) .. "\r\n") .. "--" .. "-------PublishServiceCreateAsset" .. "--" .. "\r\n"
		
		return multipartRequest(resolveMutatingNetwork(p3), "PATCH", UpdateMaskName, Text, "asset-user-auth.update-icon")
	end,
	getAsset = function(p1, Input, p2)
		-- upvalues: UrlBase (copy), HttpService (copy), FetchFunction (copy), AsPromiseFunction (copy)
		local p3 = p2 or {}
		local Network = p3.network
		local AssetsName: string = ("%s/assets/user-auth/v1/assets/%s"):format(p3.baseUrl or UrlBase.APIS, p1)
		
		if Input then
			AssetsName = ("%s?readMask=%s"):format(AssetsName, HttpService:UrlEncode(Input))
		end
		return AsPromiseFunction((FetchFunction({
			method = "GET",
			analyticsKey = "asset-user-auth.get-asset",
			network = Network,
			retry = if p2 then p2.retry else nil,
			url = AssetsName,
			decode = function(p4)
				return p4
			end
		})))
	end,
	getPreviews = function(p1, p2)
		-- upvalues: UrlBase (copy), FetchFunction (copy), AsPromiseFunction (copy)
		local p3 = p2 or {}
		
		return AsPromiseFunction((FetchFunction({
			method = "GET",
			analyticsKey = "asset-user-auth.get-previews",
			network = p3.network,
			url = ("%s/assets/user-auth/v1/assets/%s?readMask=previews"):format(p3.baseUrl or UrlBase.APIS, p1),
			decode = function(p4)
				return p4.previews or {}
			end
		})))
	end,
	updatePreviews = function(p1, Previews, p2)
		-- upvalues: UrlBase (copy), HttpService (copy), multipartRequest (copy), WithCsrfRetryModule (copy), HttpClientModule (copy), resolveMutatingNetwork (copy)
		local p3 = p2 or {}
		local _ = p3.network
		local UpdateMaskName: string = ("%s/assets/user-auth/v1/assets/%s?updateMask=previews"):format(p3.baseUrl or UrlBase.APIS, p1)
		local Text = ((((("" .. "--" .. "-------PublishServiceCreateAsset" .. "\r\n") .. "Content-Disposition: form-data; name=\"request\"" .. "\r\n") .. "Content-Type: application/json" .. "\r\n") .. "\r\n") .. HttpService:JSONEncode({ assetId = tonumber(p1), previews = Previews }) .. "\r\n") .. "--" .. "-------PublishServiceCreateAsset" .. "--" .. "\r\n"
		
		return multipartRequest(resolveMutatingNetwork(p2), "PATCH", UpdateMaskName, Text, "asset-user-auth.update-previews")
	end,
	createImageAsset = function(p1, p2, p3, p4)
		-- upvalues: UrlBase (copy), HttpService (copy), multipartRequest (copy), WithCsrfRetryModule (copy), HttpClientModule (copy), buildMultipartBody (copy), resolveMutatingNetwork (copy)
		local p5 = p4 or {}
		local _ = p5.network
		local AssetsName: string = ("%s/assets/user-auth/v1/assets"):format(p5.baseUrl or UrlBase.APIS)
		return multipartRequest(resolveMutatingNetwork(p4), "POST", AssetsName, buildMultipartBody(HttpService:JSONEncode({
			assetType = "Image",
			displayName = p3.displayName or "Game Thumbnail",
			description = p3.description or "Game thumbnail from capture",
			creationContext = {
				creator = if p3.groupId then { groupId = p3.groupId } else { userId = p3.userId or "" }
			}
		}), p1, p2), "asset-user-auth.create-image-asset")
	end,
	fetchOperation = function(p1, p2)
		-- upvalues: UrlBase (copy), FetchFunction (copy), AsPromiseFunction (copy)
		local p3 = p2 or {}
		
		return AsPromiseFunction((FetchFunction({
			method = "GET",
			analyticsKey = "asset-user-auth.get-operation",
			network = p3.network,
			url = ("%s/assets/user-auth/v1/operations/%s"):format(p3.baseUrl or UrlBase.APIS, p1),
			decode = function(p4)
				return p4
			end
		})))
	end
}