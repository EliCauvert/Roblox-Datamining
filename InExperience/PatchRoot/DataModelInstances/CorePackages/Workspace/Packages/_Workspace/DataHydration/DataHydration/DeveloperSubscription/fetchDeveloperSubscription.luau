-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.7ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local PromiseModule = require(DataHydration.Parent.Promise)
local CreatorApiHttpModule = require(DataHydration.creatorApiHttp)
local _ = require(script.Parent.DeveloperSubscriptionTypes)

local function collectionUrl(BaseUrlResult, p1): string
	return ("%s/experience-subscriptions/v1/experiences/%d/experience-subscriptions"):format(BaseUrlResult, p1)
end

local function subscriptionUrl(BaseUrlResult, p1, Id): string
	return ("%s/%s"):format(("%s/experience-subscriptions/v1/experiences/%d/experience-subscriptions"):format(BaseUrlResult, p1), Id)
end

local function normalize(Tbl) --[[ Line: 58 | Recovered 1 call inlined by the compiler ]]
	local Copy = table.clone(Tbl)
	
	if Copy.productType == nil and Copy.developerSubscriptionProductType ~= nil then
		Copy.productType = Copy.developerSubscriptionProductType
		Copy.developerSubscriptionProductType = nil
	end
	assert(typeof(Copy.id) == "string" and Copy.id ~= "", "Invalid Developer Subscription ID")
	
	return Copy
end

local function successDecoder(p1)
	-- upvalues: CreatorApiHttpModule (copy)
	local JsonDecoderResult = CreatorApiHttpModule.jsonDecoder(function(p2)
		return p2
	end)
	
	return function(p2)
		-- upvalues: JsonDecoderResult (copy), p1 (copy)
		local v1, v2, v3 = JsonDecoderResult(p2)
		
		if v2 == nil then
			assert(typeof(v1.success) == "boolean", "Invalid Developer Subscription mutation success")
			
			return {
				success = v1.success,
				responseCode = p2.statusCode,
				failureReason = v1.failureReason,
				subscription = if v1.success then p1() else nil
			}, nil, nil
		else
			return nil, v2, v3
		end
	end
end

local function imageSuccessDecoder(Id)
	-- upvalues: CreatorApiHttpModule (copy)
	local JsonDecoderResult = CreatorApiHttpModule.jsonDecoder(function(p1)
		return p1
	end)
	
	return function(p1)
		-- upvalues: JsonDecoderResult (copy), Id (copy)
		local v1, v2, v3 = JsonDecoderResult(p1)
		
		if v2 == nil then
			assert(typeof(v1) == "table", "Invalid Developer Subscription image upload response")
			assert(typeof(v1.status) == "boolean", "Invalid Developer Subscription image upload status")
			
			return {
				success = v1.status,
				responseCode = p1.statusCode,
				subscription = if v1.status then { id = Id } else nil
			}, nil, nil
		else
			return nil, v2, v3
		end
	end
end

local function v9(p1)
	-- upvalues: CreatorApiHttpModule (copy), normalize (copy)
	local v1, v2, v3 = CreatorApiHttpModule.jsonDecoder(function(p2)
		return p2
	end)(p1)
	
	if v2 ~= nil then
		return nil, v2, v3
	end
	if v1.success == false then
		return {
			success = false,
			responseCode = p1.statusCode,
			failureReason = v1.failureReason
		}, nil, nil
	end
	local Data = { success = true, responseCode = p1.statusCode }
	Data.subscription = normalize(v1.developerSubscription)
	
	return Data, nil, nil
end

local function listPage(UniverseId, Cursor, p1)
	-- upvalues: CreatorApiHttpModule (copy)
	local WithQueryResult = CreatorApiHttpModule.withQuery(("%s/experience-subscriptions/v1/experiences/%d/experience-subscriptions"):format(CreatorApiHttpModule.baseUrl(p1), UniverseId), { resultsPerPage = "50", cursor = Cursor })
	
	return CreatorApiHttpModule.get(p1, WithQueryResult, "developer-subscription.list", function(p2)
		return {
			developerSubscriptions = p2.developerSubscriptions or {},
			nextCursor = p2.nextCursor,
			hasMoreResults = p2.hasMoreResults == true
		}
	end)
end

return {
	getPermission = function(p1, p2)
		-- upvalues: CreatorApiHttpModule (copy), collectionUrl (copy)
		return CreatorApiHttpModule.get(p2, ("%s/permission"):format(collectionUrl(CreatorApiHttpModule.baseUrl(p2), p1)), "developer-subscription.permission", function(p3)
			return { canEdit = p3.canUserEditExperienceSubscription == true }
		end)
	end,
	getPrices = function(p1, p2)
		-- upvalues: CreatorApiHttpModule (copy), collectionUrl (copy)
		return CreatorApiHttpModule.get(p2, ("%s/prices"):format(collectionUrl(CreatorApiHttpModule.baseUrl(p2), p1)), "developer-subscription.prices", function(p3)
			return { priceTierPrices = p3.priceTierPrices or {} }
		end)
	end,
	list = function(UniverseId, p1)
		-- upvalues: listPage (copy), PromiseModule (copy)
		local DeveloperSubscriptions = {}
		local T = {}
		local T1 = {}
		
		local function fetchNext(Cursor, A)
			-- upvalues: listPage (upval), UniverseId (copy), p1 (copy), T1 (copy), DeveloperSubscriptions (copy), PromiseModule (upval), T (copy), fetchNext (copy)
			return listPage(UniverseId, Cursor, p1):andThen(function(Result)
				-- upvalues: UniverseId (upval), T1 (upval), DeveloperSubscriptions (upval), PromiseModule (upval), T (upval), A (copy), fetchNext (upval)
				for _, DeveloperSubscription in Result.developerSubscriptions do
					local Copy = table.clone(DeveloperSubscription)
					
					if Copy.productType == nil and Copy.developerSubscriptionProductType ~= nil then
						Copy.productType = Copy.developerSubscriptionProductType
						Copy.developerSubscriptionProductType = nil
					end
					assert(typeof(Copy.id) == "string" and Copy.id ~= "", "Invalid Developer Subscription ID")
					assert(Copy.universeId == nil or Copy.universeId == UniverseId, "Developer Subscription list contains an item from another universe")
					assert(not T1[Copy.id], "Developer Subscription list contains a duplicate ID")
					T1[Copy.id] = true
					table.insert(DeveloperSubscriptions, Copy)
				end
				local NextCursor = Result.nextCursor
				
				if not Result.hasMoreResults then
					return { developerSubscriptions = DeveloperSubscriptions }
				elseif NextCursor == nil or NextCursor == "" then
					return PromiseModule.reject({
						code = "IncompleteDeveloperSubscriptionList",
						message = "The service reported another page without a cursor",
						developerSubscriptions = DeveloperSubscriptions
					})
				elseif T[NextCursor] or A >= 50 then
					return PromiseModule.reject({
						code = "IncompleteDeveloperSubscriptionList",
						message = if T[NextCursor] then "Repeated cursor" else "Page limit reached",
						developerSubscriptions = DeveloperSubscriptions,
						nextCursor = NextCursor
					})
				else
					T[NextCursor] = true
					
					return fetchNext(NextCursor, A + 1)
				end
			end)
		end
		
		return fetchNext(nil, 1)
	end,
	get = function(UniverseId, PermissionName, p2)
		-- upvalues: CreatorApiHttpModule (copy)
		return CreatorApiHttpModule.get(p2, ("%s/%s"):format(("%s/experience-subscriptions/v1/experiences/%d/experience-subscriptions"):format(CreatorApiHttpModule.baseUrl(p2), UniverseId), PermissionName), "developer-subscription.get", function(Tbl)
			-- upvalues: PermissionName (copy), UniverseId (copy)
			local Copy = table.clone(Tbl)
			
			if Copy.productType == nil and Copy.developerSubscriptionProductType ~= nil then
				Copy.productType = Copy.developerSubscriptionProductType
				Copy.developerSubscriptionProductType = nil
			end
			assert(typeof(Copy.id) == "string" and Copy.id ~= "", "Invalid Developer Subscription ID")
			assert(Copy.id == PermissionName, "Developer Subscription response ID does not match the requested ID")
			assert(Copy.universeId == nil or Copy.universeId == UniverseId, "Developer Subscription response universe does not match the requested universe")
			
			return Copy
		end)
	end,
	create = function(p2, p3, p4)
		-- upvalues: CreatorApiHttpModule (copy), v9 (copy)
		return CreatorApiHttpModule.json(CreatorApiHttpModule.mutatingNetwork(p4), "POST", ("%s/experience-subscriptions/v1/experiences/%d/experience-subscriptions"):format(CreatorApiHttpModule.baseUrl(p4), p2), {
			productName = p3.name,
			productDescription = p3.description,
			productType = p3.productType,
			basePriceId = p3.basePriceId,
			currencyType = p3.currencyType,
			priceInRobux = p3.priceInRobux,
			isRegionalPricingEnabled = p3.isRegionalPricingEnabled
		}, "developer-subscription.create", v9)
	end,
	update = function(p2, Id, p3, p4)
		-- upvalues: CreatorApiHttpModule (copy)
		local JsonFunction = CreatorApiHttpModule.json
		local MutatingNetworkResult = CreatorApiHttpModule.mutatingNetwork(p4)
		local Text: string = ("%s/%s"):format(("%s/experience-subscriptions/v1/experiences/%d/experience-subscriptions"):format(CreatorApiHttpModule.baseUrl(p4), p2), Id)
		local Data = {
			description = p3.description,
			basePriceId = p3.basePriceId,
			currencyType = p3.currencyType,
			priceInRobux = p3.priceInRobux,
			isRegionalPricingEnabled = p3.isRegionalPricingEnabled
		}
		
		local function v35()
			-- upvalues: Id (copy), p3 (copy)
			return {
				id = Id,
				description = p3.description,
				basePriceId = p3.basePriceId,
				priceInRobux = p3.priceInRobux
			}
		end
		
		local JsonDecoderResult = CreatorApiHttpModule.jsonDecoder(function(p5)
			return p5
		end)
		
		return JsonFunction(MutatingNetworkResult, "PATCH", Text, Data, "developer-subscription.update", function(p5)
			-- upvalues: JsonDecoderResult (copy), v35 (copy)
			local v1, v2, v3 = JsonDecoderResult(p5)
			
			if v2 == nil then
				assert(typeof(v1.success) == "boolean", "Invalid Developer Subscription mutation success")
				
				return {
					success = v1.success,
					responseCode = p5.statusCode,
					failureReason = v1.failureReason,
					subscription = if v1.success then v35() else nil
				}, nil, nil
			else
				return nil, v2, v3
			end
		end)
	end,
	uploadImage = function(p2, Id, p3, p4, p5)
		-- upvalues: CreatorApiHttpModule (copy), subscriptionUrl (copy)
		local MultipartFunction = CreatorApiHttpModule.multipart
		local MutatingNetworkResult = CreatorApiHttpModule.mutatingNetwork(p5)
		local UploadName: string = ("%s/upload-image"):format(subscriptionUrl(CreatorApiHttpModule.baseUrl(p5), p2, Id))
		local List = {
			{ name = "ActingUserId", value = tostring(p3) },
			CreatorApiHttpModule.imagePart(p4)
		}
		local JsonDecoderResult = CreatorApiHttpModule.jsonDecoder(function(p6)
			return p6
		end)
		
		return MultipartFunction(MutatingNetworkResult, "POST", UploadName, List, "developer-subscription.upload-image", function(p6)
			-- upvalues: JsonDecoderResult (copy), Id (copy)
			local v1, v2, v3 = JsonDecoderResult(p6)
			
			if v2 == nil then
				assert(typeof(v1) == "table", "Invalid Developer Subscription image upload response")
				assert(typeof(v1.status) == "boolean", "Invalid Developer Subscription image upload status")
				
				return {
					success = v1.status,
					responseCode = p6.statusCode,
					subscription = if v1.status then { id = Id } else nil
				}, nil, nil
			else
				return nil, v2, v3
			end
		end)
	end,
	activate = function(p2, Id, p3)
		-- upvalues: CreatorApiHttpModule (copy), subscriptionUrl (copy)
		local JsonFunction = CreatorApiHttpModule.json
		local MutatingNetworkResult = CreatorApiHttpModule.mutatingNetwork(p3)
		local ActivateName: string = ("%s/activate"):format(subscriptionUrl(CreatorApiHttpModule.baseUrl(p3), p2, Id))
		
		local function v43()
			-- upvalues: Id (copy)
			return { id = Id }
		end
		
		local JsonDecoderResult = CreatorApiHttpModule.jsonDecoder(function(p4)
			return p4
		end)
		
		return JsonFunction(MutatingNetworkResult, "POST", ActivateName, nil, "developer-subscription.activate", function(p4)
			-- upvalues: JsonDecoderResult (copy), v43 (copy)
			local v1, v2, v3 = JsonDecoderResult(p4)
			
			if v2 == nil then
				assert(typeof(v1.success) == "boolean", "Invalid Developer Subscription mutation success")
				
				return {
					success = v1.success,
					responseCode = p4.statusCode,
					failureReason = v1.failureReason,
					subscription = if v1.success then v43() else nil
				}, nil, nil
			else
				return nil, v2, v3
			end
		end)
	end,
	deactivate = function(p2, Id, p3, p4)
		-- upvalues: CreatorApiHttpModule (copy), subscriptionUrl (copy)
		local WithQueryResult = CreatorApiHttpModule.withQuery(("%s/deactivate"):format(subscriptionUrl(CreatorApiHttpModule.baseUrl(p4), p2, Id)), { cancelRenewals = tostring(p3) })
		local JsonFunction = CreatorApiHttpModule.json
		local MutatingNetworkResult = CreatorApiHttpModule.mutatingNetwork(p4)
		
		local function v47()
			-- upvalues: Id (copy)
			return { id = Id }
		end
		
		local JsonDecoderResult = CreatorApiHttpModule.jsonDecoder(function(p5)
			return p5
		end)
		
		return JsonFunction(MutatingNetworkResult, "POST", WithQueryResult, nil, "developer-subscription.deactivate", function(p5)
			-- upvalues: JsonDecoderResult (copy), v47 (copy)
			local v1, v2, v3 = JsonDecoderResult(p5)
			
			if v2 == nil then
				assert(typeof(v1.success) == "boolean", "Invalid Developer Subscription mutation success")
				
				return {
					success = v1.success,
					responseCode = p5.statusCode,
					failureReason = v1.failureReason,
					subscription = if v1.success then v47() else nil
				}, nil, nil
			else
				return nil, v2, v3
			end
		end)
	end,
	delete = function(p2, Id, p3)
		-- upvalues: CreatorApiHttpModule (copy)
		local JsonFunction = CreatorApiHttpModule.json
		local MutatingNetworkResult = CreatorApiHttpModule.mutatingNetwork(p3)
		local Text: string = ("%s/%s"):format(("%s/experience-subscriptions/v1/experiences/%d/experience-subscriptions"):format(CreatorApiHttpModule.baseUrl(p3), p2), Id)
		
		local function v51()
			-- upvalues: Id (copy)
			return { id = Id }
		end
		
		local JsonDecoderResult = CreatorApiHttpModule.jsonDecoder(function(p4)
			return p4
		end)
		
		return JsonFunction(MutatingNetworkResult, "DELETE", Text, nil, "developer-subscription.delete", function(p4)
			-- upvalues: JsonDecoderResult (copy), v51 (copy)
			local v1, v2, v3 = JsonDecoderResult(p4)
			
			if v2 == nil then
				assert(typeof(v1.success) == "boolean", "Invalid Developer Subscription mutation success")
				
				return {
					success = v1.success,
					responseCode = p4.statusCode,
					failureReason = v1.failureReason,
					subscription = if v1.success then v51() else nil
				}, nil, nil
			else
				return nil, v2, v3
			end
		end)
	end
}