-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 19.5ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local _ = require(Parent.HttpClient)
local StatusCodes = require(Parent.Http).StatusCodes
local PromiseModule = require(Parent.Promise)
local CreateSingleEntityResolverModule = require(DataHydration.createSingleEntityResolver)
local FFlagDataHydrationPreserveIncompleteCatalogResultsModule = require(DataHydration.Flags.FFlagDataHydrationPreserveIncompleteCatalogResults)
local FFlagBuildExperienceMonetizationManageKindsModule = require(DataHydration.Flags.FFlagBuildExperienceMonetizationManageKinds)
local DataHydrationUtilsModule = require(DataHydration.DataHydrationUtils)
local FetchDeveloperSubscriptionModule = require(script.Parent.fetchDeveloperSubscription)
local DeveloperSubscriptionTypesModule = require(script.Parent.DeveloperSubscriptionTypes)
local Frozen = table.freeze({
	errorMessage = "The local user changed while the Developer Subscription request was running"
})

return function(p1)
	-- upvalues: DataHydrationUtilsModule (copy), FetchDeveloperSubscriptionModule (copy), FFlagDataHydrationPreserveIncompleteCatalogResultsModule (copy), PromiseModule (copy), CreateSingleEntityResolverModule (copy), Frozen (copy), FFlagBuildExperienceMonetizationManageKindsModule (copy), StatusCodes (copy), DeveloperSubscriptionTypesModule (copy)
	local p2 = p1 or {}
	local Data = { network = p2.network, baseUrl = p2.baseUrl }
	local GetLocalPlayerUserId = p2.getLocalPlayerUserId or DataHydrationUtilsModule.getLocalPlayerUserId
	local ObserveLocalPlayerUserId = p2.observeLocalPlayerUserId or DataHydrationUtilsModule.observeLocalPlayerUserId
	local Generation = 0
	local Flag = false
	local SingleEntityResolverModule = CreateSingleEntityResolverModule(function(p3)
		-- upvalues: FetchDeveloperSubscriptionModule (upval), Data (copy), FFlagDataHydrationPreserveIncompleteCatalogResultsModule (upval), PromiseModule (upval)
		local ListResult = FetchDeveloperSubscriptionModule.list(p3, Data)
		
		if FFlagDataHydrationPreserveIncompleteCatalogResultsModule then
			return ListResult:catch(function(Err)
				-- upvalues: PromiseModule (upval)
				if typeof(Err) == "table" and Err.code == "IncompleteDeveloperSubscriptionList" then
					return {
						isIncomplete = true,
						developerSubscriptions = Err.developerSubscriptions,
						nextCursor = Err.nextCursor
					}
				else
					return PromiseModule.reject(Err)
				end
			end)
		else
			return ListResult
		end
	end, {
		cache = if FFlagDataHydrationPreserveIncompleteCatalogResultsModule then {
			ttlSecondsForItem = function(p3)
				return if p3.isIncomplete then 60 else nil
			end
		} else nil,
		resolver = { replaceItems = true }
	})
	local Callback = ObserveLocalPlayerUserId(function()
		-- upvalues: Generation (ref)
		Generation += 1
	end)
	
	local function verificationError(Id, p3, p4, Cause)
		return {
			outcome = "unverified",
			errorMessage = `The Developer Subscription request could not be confirmed: {p3}. ` .. "Do not automatically retry the write; inspect existing subscriptions first.",
			subscription = p4 or (if Id == nil then nil else { id = Id }),
			cause = Cause
		}
	end
	
	local function failedError(Id, ErrorMessage, Cause)
		return {
			outcome = "failed",
			errorMessage = `The Developer Subscription request was rejected: {ErrorMessage}.`,
			subscription = if Id == nil then nil else { id = Id },
			cause = Cause
		}
	end
	
	local function captureMutationToken()
		-- upvalues: GetLocalPlayerUserId (copy), Generation (ref)
		local LocalPlayerUserId = GetLocalPlayerUserId()
		
		if LocalPlayerUserId == nil then
			return nil, {
				outcome = "failed",
				errorMessage = "The Developer Subscription request was rejected: a signed-in local user is required.",
				subscription = nil,
				cause = nil
			}
		else
			return { generation = Generation, userId = LocalPlayerUserId }, nil
		end
	end
	
	local function isTokenCurrent(p3): boolean --[[ Line: 130 | Recovered 11 calls inlined by the compiler ]]
		-- upvalues: Flag (ref), Generation (ref), GetLocalPlayerUserId (copy)
		return not Flag and (p3.generation == Generation and p3.userId == GetLocalPlayerUserId())
	end
	
	local function currentTokenError(p3) --[[ Line: 134 | Recovered 10 calls inlined by the compiler ]]
		-- upvalues: Flag (ref), Generation (ref), GetLocalPlayerUserId (copy), Frozen (upval), isTokenCurrent (copy)
		local IsTokenCurrent: boolean = isTokenCurrent(p3)
		
		return if IsTokenCurrent then nil else Frozen
	end
	
	local function refreshInventory(p3)
		-- upvalues: Flag (ref), FFlagBuildExperienceMonetizationManageKindsModule (upval), SingleEntityResolverModule (copy)
		if not Flag then
			if FFlagBuildExperienceMonetizationManageKindsModule then
				SingleEntityResolverModule.refetch(p3)
				
				return
			end
			SingleEntityResolverModule.clear()
			SingleEntityResolverModule.fetch(p3)
		end
	end
	
	local function mutationResult(Promise, Id)
		-- upvalues: PromiseModule (upval), failedError (copy), StatusCodes (upval)
		return Promise:andThen(function(Result)
			-- upvalues: PromiseModule (upval), failedError (upval), Id (copy)
			if Result.success then
				return assert(Result.subscription, "A successful Developer Subscription mutation must return its identity")
			else
				return PromiseModule.reject((failedError(Id, `the service returned failureReason {tostring(Result.failureReason)}`, Result)))
			end
		end, function(Cause)
			-- upvalues: StatusCodes (upval), PromiseModule (upval), failedError (upval), Id (copy)
			if typeof(Cause) == "table" and Cause.responseCode ~= nil and StatusCodes.BAD_REQUEST <= Cause.responseCode and Cause.responseCode < StatusCodes.INTERNAL_SERVER_ERROR and Cause.responseCode ~= StatusCodes.REQUEST_TIMEOUT then
				return PromiseModule.reject((failedError(Id, Cause.errorMessage or "the service rejected the write", Cause)))
			else
				return PromiseModule.reject({
					outcome = "unverified",
					errorMessage = "The Developer Subscription request could not be confirmed: the write outcome is unknown. Do not automatically retry the write; inspect existing subscriptions first.",
					subscription = if Id == nil then nil else { id = Id },
					cause = Cause
				})
			end
		end)
	end
	
	local function verifyRead(p3, Callback, Callback1, TheSubscriptionDidNotBeginDeactivation, Id)
		-- upvalues: Flag (ref), Generation (ref), GetLocalPlayerUserId (copy), Frozen (upval), PromiseModule (upval), isTokenCurrent (copy), currentTokenError (copy)
		local CurrentTokenErrorResult = currentTokenError(p3)
		
		if CurrentTokenErrorResult == nil then
			return Callback():andThen(function(Result)
				-- upvalues: p3 (copy), Flag (upval), Generation (upval), GetLocalPlayerUserId (upval), Frozen (upval), PromiseModule (upval), Id (copy), Callback1 (copy), TheSubscriptionDidNotBeginDeactivation (copy), isTokenCurrent (upval), currentTokenError (upval)
				local CurrentTokenErrorResult = currentTokenError(p3)
				
				if CurrentTokenErrorResult ~= nil then
					return PromiseModule.reject({
						outcome = "unverified",
						errorMessage = "The Developer Subscription request could not be confirmed: the local user changed during readback. Do not automatically retry the write; inspect existing subscriptions first.",
						subscription = if Id == nil then nil else { id = Id },
						cause = CurrentTokenErrorResult
					})
				elseif Callback1(Result) then
					return Result
				else
					return PromiseModule.reject({
						outcome = "unverified",
						cause = nil,
						errorMessage = `The Developer Subscription request could not be confirmed: {TheSubscriptionDidNotBeginDeactivation}. ` .. "Do not automatically retry the write; inspect existing subscriptions first.",
						subscription = Result or (if Id == nil then nil else { id = Id })
					})
				end
			end, function(Cause)
				-- upvalues: Frozen (upval), p3 (copy), Flag (upval), Generation (upval), GetLocalPlayerUserId (upval), PromiseModule (upval), Id (copy), TheSubscriptionDidNotBeginDeactivation (copy), isTokenCurrent (upval), currentTokenError (upval)
				if Cause ~= Frozen then
					if currentTokenError(p3) == nil then
						return PromiseModule.reject({
							outcome = "unverified",
							errorMessage = `The Developer Subscription request could not be confirmed: {TheSubscriptionDidNotBeginDeactivation}. ` .. "Do not automatically retry the write; inspect existing subscriptions first.",
							subscription = if Id == nil then nil else { id = Id },
							cause = Cause
						})
					end
				end
				return PromiseModule.reject({
					outcome = "unverified",
					errorMessage = "The Developer Subscription request could not be confirmed: the local user changed during readback. Do not automatically retry the write; inspect existing subscriptions first.",
					subscription = if Id == nil then nil else { id = Id },
					cause = Cause
				})
			end)
		else
			return PromiseModule.reject({
				outcome = "unverified",
				errorMessage = "The Developer Subscription request could not be confirmed: the local user changed during readback. Do not automatically retry the write; inspect existing subscriptions first.",
				subscription = if Id == nil then nil else { id = Id },
				cause = CurrentTokenErrorResult
			})
		end
	end
	
	local function tokenBoundGet(p3, p4, Id)
		-- upvalues: Flag (ref), Generation (ref), GetLocalPlayerUserId (copy), Frozen (upval), PromiseModule (upval), FetchDeveloperSubscriptionModule (upval), Data (copy), isTokenCurrent (copy), currentTokenError (copy)
		local CurrentTokenErrorResult = currentTokenError(p3)
		
		if CurrentTokenErrorResult == nil then
			return FetchDeveloperSubscriptionModule.get(p4, Id, Data):andThen(function(Result)
				-- upvalues: p3 (copy), Flag (upval), Generation (upval), GetLocalPlayerUserId (upval), Frozen (upval), PromiseModule (upval), isTokenCurrent (upval), currentTokenError (upval)
				local CurrentTokenErrorResult = currentTokenError(p3)
				
				return if CurrentTokenErrorResult == nil then Result else PromiseModule.reject(CurrentTokenErrorResult)
			end)
		else
			return PromiseModule.reject(CurrentTokenErrorResult)
		end
	end
	
	local function withMutationPreflight(p3, Id, Callback)
		-- upvalues: GetLocalPlayerUserId (copy), Generation (ref), PromiseModule (upval), tokenBoundGet (copy), Flag (ref), Frozen (upval), failedError (copy), isTokenCurrent (copy), currentTokenError (copy)
		local LocalPlayerUserId = GetLocalPlayerUserId()
		local v1 = nil
		local Config = nil
		
		if LocalPlayerUserId == nil then
			v1 = nil
			Config = {
				outcome = "failed",
				errorMessage = "The Developer Subscription request was rejected: a signed-in local user is required.",
				subscription = nil,
				cause = nil
			}
		else
			v1 = { generation = Generation, userId = LocalPlayerUserId }
			Config = nil
		end
		if v1 == nil then
			return PromiseModule.reject(Config)
		else
			return tokenBoundGet(v1, p3, Id):andThen(function(Result)
				-- upvalues: v1 (copy), Flag (upval), Generation (upval), GetLocalPlayerUserId (upval), Frozen (upval), PromiseModule (upval), failedError (upval), Id (copy), Callback (copy), isTokenCurrent (upval), currentTokenError (upval)
				local CurrentTokenErrorResult = currentTokenError(v1)
				
				if CurrentTokenErrorResult == nil then
					return Callback(v1, Result)
				else
					return PromiseModule.reject((failedError(Id, CurrentTokenErrorResult.errorMessage, CurrentTokenErrorResult)))
				end
			end, function(Cause)
				-- upvalues: PromiseModule (upval), failedError (upval), Id (copy)
				return PromiseModule.reject((failedError(Id, if typeof(Cause) == "table" and typeof(Cause.errorMessage) == "string" then Cause.errorMessage else "the subscription could not be read before the write", Cause)))
			end)
		end
	end
	
	local function runMutation(p3, Id, Callback)
		-- upvalues: Flag (ref), Generation (ref), GetLocalPlayerUserId (copy), Frozen (upval), PromiseModule (upval), failedError (copy), StatusCodes (upval), isTokenCurrent (copy), currentTokenError (copy)
		local CurrentTokenErrorResult = currentTokenError(p3)
		
		if CurrentTokenErrorResult == nil then
			return Callback():andThen(function(Result)
				-- upvalues: PromiseModule (upval), failedError (upval), Id (copy)
				if Result.success then
					return assert(Result.subscription, "A successful Developer Subscription mutation must return its identity")
				else
					return PromiseModule.reject((failedError(Id, `the service returned failureReason {tostring(Result.failureReason)}`, Result)))
				end
			end, function(Cause)
				-- upvalues: StatusCodes (upval), PromiseModule (upval), failedError (upval), Id (copy)
				if typeof(Cause) == "table" and Cause.responseCode ~= nil and StatusCodes.BAD_REQUEST <= Cause.responseCode and Cause.responseCode < StatusCodes.INTERNAL_SERVER_ERROR and Cause.responseCode ~= StatusCodes.REQUEST_TIMEOUT then
					return PromiseModule.reject((failedError(Id, Cause.errorMessage or "the service rejected the write", Cause)))
				else
					return PromiseModule.reject({
						outcome = "unverified",
						errorMessage = "The Developer Subscription request could not be confirmed: the write outcome is unknown. Do not automatically retry the write; inspect existing subscriptions first.",
						subscription = if Id == nil then nil else { id = Id },
						cause = Cause
					})
				end
			end):andThen(function(Result)
				-- upvalues: p3 (copy), Flag (upval), Generation (upval), GetLocalPlayerUserId (upval), Frozen (upval), PromiseModule (upval), Id (copy), isTokenCurrent (upval), currentTokenError (upval)
				local CurrentTokenErrorResult = currentTokenError(p3)
				
				return if CurrentTokenErrorResult == nil then Result else PromiseModule.reject({
					outcome = "unverified",
					errorMessage = "The Developer Subscription request could not be confirmed: the local user changed after the write. Do not automatically retry the write; inspect existing subscriptions first.",
					subscription = Result or (if Id == nil then nil else { id = Id }),
					cause = CurrentTokenErrorResult
				})
			end)
		else
			return PromiseModule.reject((failedError(Id, CurrentTokenErrorResult.errorMessage, CurrentTokenErrorResult)))
		end
	end
	
	local function reconcileMutation(p3, Promise)
		-- upvalues: Flag (ref), FFlagBuildExperienceMonetizationManageKindsModule (upval), SingleEntityResolverModule (copy), PromiseModule (upval)
		return Promise:andThen(function(Result)
			-- upvalues: p3 (copy), Flag (upval), FFlagBuildExperienceMonetizationManageKindsModule (upval), SingleEntityResolverModule (upval)
			if not Flag then
				if FFlagBuildExperienceMonetizationManageKindsModule then
					SingleEntityResolverModule.refetch(p3)
					
					return Result
				end
				SingleEntityResolverModule.clear()
				SingleEntityResolverModule.fetch(p3)
			end
			return Result
		end, function(p4)
			-- upvalues: p3 (copy), Flag (upval), FFlagBuildExperienceMonetizationManageKindsModule (upval), SingleEntityResolverModule (upval), PromiseModule (upval)
			if typeof(p4) == "table" and p4.outcome == "unverified" and not Flag then
				if FFlagBuildExperienceMonetizationManageKindsModule then
					SingleEntityResolverModule.refetch(p3)
				else
					SingleEntityResolverModule.clear()
					SingleEntityResolverModule.fetch(p3)
				end
			end
			return PromiseModule.reject(p4)
		end)
	end
	
	local List = {
		"description",
		"basePriceId",
		"currencyType",
		"priceInRobux",
		"isRegionalPricingEnabled"
	}
	
	local function readBackMutation(p3, p4, Id, p5, p6, Enabled)
		-- upvalues: tokenBoundGet (copy), PromiseModule (upval), DeveloperSubscriptionTypesModule (upval), List (copy), Frozen (upval), Flag (ref), Generation (ref), GetLocalPlayerUserId (copy), isTokenCurrent (copy), currentTokenError (copy)
		return tokenBoundGet(p3, p4, Id):andThen(function(Result)
			-- upvalues: p6 (copy), p5 (copy), PromiseModule (upval), Id (copy), DeveloperSubscriptionTypesModule (upval), List (upval), Enabled (copy)
			if p6 then
				if Result.name ~= p5.name then
					return PromiseModule.reject({
						outcome = "unverified",
						errorMessage = "The Developer Subscription request could not be confirmed: the stored name does not match. Do not automatically retry the write; inspect existing subscriptions first.",
						cause = nil,
						subscription = Result or (if Id == nil then nil else { id = Id })
					})
				end
				if Result.productType ~= p5.productType then
					return PromiseModule.reject({
						outcome = "unverified",
						errorMessage = "The Developer Subscription request could not be confirmed: the stored product type does not match. Do not automatically retry the write; inspect existing subscriptions first.",
						cause = nil,
						subscription = Result or (if Id == nil then nil else { id = Id })
					})
				end
				if Result.productStatusType ~= DeveloperSubscriptionTypesModule.ProductStatusType.Inactive then
					return PromiseModule.reject({
						outcome = "unverified",
						errorMessage = "The Developer Subscription request could not be confirmed: the new subscription is not inactive. Do not automatically retry the write; inspect existing subscriptions first.",
						cause = nil,
						subscription = Result or (if Id == nil then nil else { id = Id })
					})
				end
			end
			for _, Value in List do
				if (Enabled ~= true or Value ~= "description") and p5[Value] ~= nil and Result[Value] ~= p5[Value] then
					return PromiseModule.reject({
						outcome = "unverified",
						cause = nil,
						errorMessage = `The Developer Subscription request could not be confirmed: {`the stored {Value} does not match`}. ` .. "Do not automatically retry the write; inspect existing subscriptions first.",
						subscription = Result or (if Id == nil then nil else { id = Id })
					})
				end
			end
			return Result
		end, function(Cause)
			-- upvalues: Frozen (upval), p3 (copy), Flag (upval), Generation (upval), GetLocalPlayerUserId (upval), PromiseModule (upval), Id (copy), isTokenCurrent (upval), currentTokenError (upval)
			if Cause ~= Frozen then
				if currentTokenError(p3) == nil then
					return PromiseModule.reject({
						outcome = "unverified",
						errorMessage = "The Developer Subscription request could not be confirmed: the authoritative readback failed. Do not automatically retry the write; inspect existing subscriptions first.",
						subscription = if Id == nil then nil else { id = Id },
						cause = Cause
					})
				end
			end
			return PromiseModule.reject({
				outcome = "unverified",
				errorMessage = "The Developer Subscription request could not be confirmed: the local user changed during readback. Do not automatically retry the write; inspect existing subscriptions first.",
				subscription = if Id == nil then nil else { id = Id },
				cause = Cause
			})
		end)
	end
	
	local function describeError(Cause) --[[ Line: 347 | Recovered 1 call inlined by the compiler ]]
		return if typeof(Cause) == "table" and typeof(Cause.errorMessage) == "string" then Cause.errorMessage else tostring(Cause)
	end
	
	local function imageBlocker(Id, Cause) --[[ Line: 355 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: DeveloperSubscriptionTypesModule (upval)
		local ProductStatusType = Cause.productStatusType
		
		return if ProductStatusType == DeveloperSubscriptionTypesModule.ProductStatusType.Inactive or ProductStatusType == DeveloperSubscriptionTypesModule.ProductStatusType.Active or ProductStatusType == DeveloperSubscriptionTypesModule.ProductStatusType.OffSale then nil else {
			outcome = "failed",
			errorMessage = "The Developer Subscription request was rejected: images can only be changed while a subscription is in a stable state.",
			subscription = if Id == nil then nil else { id = Id },
			cause = Cause
		}
	end
	
	local function sendImage(p7, p8, Id, ImageAssetId, p9)
		-- upvalues: runMutation (copy), FetchDeveloperSubscriptionModule (upval), Data (copy), verifyRead (copy), tokenBoundGet (copy)
		return runMutation(p7, Id, function()
			-- upvalues: FetchDeveloperSubscriptionModule (upval), p8 (copy), Id (copy), p7 (copy), p9 (copy), Data (upval)
			return FetchDeveloperSubscriptionModule.uploadImage(p8, Id, p7.userId, p9, Data)
		end):andThen(function()
			-- upvalues: verifyRead (upval), p7 (copy), tokenBoundGet (upval), p8 (copy), Id (copy), ImageAssetId (copy)
			return verifyRead(p7, function()
				-- upvalues: tokenBoundGet (upval), p7 (upval), p8 (upval), Id (upval)
				return tokenBoundGet(p7, p8, Id)
			end, function(p10): boolean
				-- upvalues: ImageAssetId (upval)
				return p10.imageAssetId ~= nil and (p10.imageAssetId > 0 and p10.imageAssetId ~= ImageAssetId)
			end, "the uploaded image did not appear in authoritative reads", Id)
		end)
	end
	
	local function attachImage(p7, p8, Cause, ImageFile, p9, p10)
		-- upvalues: DeveloperSubscriptionTypesModule (upval), PromiseModule (upval), sendImage (copy), imageBlocker (copy), describeError (copy)
		local Id = Cause.id
		local ImageBlockerResult = imageBlocker(Id, Cause)
		
		return (if ImageBlockerResult == nil then sendImage(p7, p8, Cause.id, Cause.imageAssetId, ImageFile) else PromiseModule.reject(ImageBlockerResult)):catch(function(Err)
			-- upvalues: Cause (copy), PromiseModule (upval), p9 (copy), p10 (copy), describeError (upval)
			return PromiseModule.reject({
				outcome = "unverified",
				errorMessage = `{p9}, but its image could not be attached: {describeError(Err)} {p10}`,
				subscription = if typeof(Err) == "table" and Err.outcome == "unverified" and Err.subscription ~= nil then Err.subscription else Cause,
				cause = Err
			})
		end)
	end
	
	local function uploadImage(p7, Id, ImageFile)
		-- upvalues: withMutationPreflight (copy), DeveloperSubscriptionTypesModule (upval), PromiseModule (upval), sendImage (copy), reconcileMutation (copy), imageBlocker (copy)
		return reconcileMutation(p7, (withMutationPreflight(p7, Id, function(p8, Cause)
			-- upvalues: Id (copy), DeveloperSubscriptionTypesModule (upval), PromiseModule (upval), sendImage (upval), p7 (copy), ImageFile (copy), imageBlocker (upval)
			local ImageBlockerResult = imageBlocker(Id, Cause)
			
			if ImageBlockerResult == nil then
				return sendImage(p8, p7, Id, Cause.imageAssetId, ImageFile)
			else
				return PromiseModule.reject(ImageBlockerResult)
			end
		end)))
	end
	
	return {
		getSubscriptions = SingleEntityResolverModule.get,
		fetchSubscriptions = SingleEntityResolverModule.fetch,
		getAndFetchSubscriptions = SingleEntityResolverModule.getAndFetch,
		getAccountResetGeneration = SingleEntityResolverModule.getAccountResetGeneration,
		getPermission = function(p7)
			-- upvalues: FetchDeveloperSubscriptionModule (upval), Data (copy)
			return FetchDeveloperSubscriptionModule.getPermission(p7, Data)
		end,
		getPrices = function(p7)
			-- upvalues: FetchDeveloperSubscriptionModule (upval), Data (copy)
			return FetchDeveloperSubscriptionModule.getPrices(p7, Data)
		end,
		list = function(p7)
			-- upvalues: FetchDeveloperSubscriptionModule (upval), Data (copy)
			return FetchDeveloperSubscriptionModule.list(p7, Data)
		end,
		get = function(p7, p8)
			-- upvalues: FetchDeveloperSubscriptionModule (upval), Data (copy)
			return FetchDeveloperSubscriptionModule.get(p7, p8, Data)
		end,
		create = function(p7, p8)
			-- upvalues: GetLocalPlayerUserId (copy), Generation (ref), PromiseModule (upval), runMutation (copy), FetchDeveloperSubscriptionModule (upval), Data (copy), readBackMutation (copy), attachImage (copy), reconcileMutation (copy)
			local LocalPlayerUserId = GetLocalPlayerUserId()
			local v1 = nil
			local Config = nil
			
			if LocalPlayerUserId == nil then
				v1 = nil
				Config = {
					outcome = "failed",
					errorMessage = "The Developer Subscription request was rejected: a signed-in local user is required.",
					subscription = nil,
					cause = nil
				}
			else
				v1 = { generation = Generation, userId = LocalPlayerUserId }
				Config = nil
			end
			if v1 == nil then
				return PromiseModule.reject(Config)
			else
				return reconcileMutation(p7, (runMutation(v1, nil, function()
					-- upvalues: FetchDeveloperSubscriptionModule (upval), p7 (copy), p8 (copy), Data (upval)
					return FetchDeveloperSubscriptionModule.create(p7, p8, Data)
				end):andThen(function(Result)
					-- upvalues: readBackMutation (upval), v1 (copy), p7 (copy), p8 (copy), attachImage (upval)
					return readBackMutation(v1, p7, Result.id, p8, true):andThen(function(Result)
						-- upvalues: p8 (upval), attachImage (upval), v1 (upval), p7 (upval)
						local ImageFile = p8.imageFile
						
						if ImageFile == nil then
							return Result
						else
							return attachImage(v1, p7, Result, ImageFile, "The subscription was created and is inactive", "Do not create it again. Retry only the image with an update action.")
						end
					end)
				end)))
			end
		end,
		update = function(p7, Id, p8, p9)
			-- upvalues: List (copy), uploadImage (copy), GetLocalPlayerUserId (copy), Generation (ref), PromiseModule (upval), runMutation (copy), FetchDeveloperSubscriptionModule (upval), Data (copy), readBackMutation (copy), attachImage (copy), reconcileMutation (copy)
			local ImageFile = p8.imageFile
			
			if ImageFile ~= nil then
				local Flag = false
				
				for _, Value in List do
					if p8[Value] ~= nil then
						Flag = true
						break
					end
				end
				if not Flag then
					return uploadImage(p7, Id, ImageFile)
				end
			end
			local LocalPlayerUserId = GetLocalPlayerUserId()
			local v1 = nil
			local Config = nil
			
			if LocalPlayerUserId == nil then
				v1 = nil
				Config = {
					outcome = "failed",
					errorMessage = "The Developer Subscription request was rejected: a signed-in local user is required.",
					subscription = nil,
					cause = nil
				}
			else
				v1 = { generation = Generation, userId = LocalPlayerUserId }
				Config = nil
			end
			if v1 == nil then
				return PromiseModule.reject(Config)
			else
				return reconcileMutation(p7, (runMutation(v1, Id, function()
					-- upvalues: FetchDeveloperSubscriptionModule (upval), p7 (copy), Id (copy), p8 (copy), Data (upval)
					return FetchDeveloperSubscriptionModule.update(p7, Id, p8, Data)
				end):andThen(function()
					-- upvalues: readBackMutation (upval), v1 (copy), p7 (copy), Id (copy), p8 (copy), p9 (copy), ImageFile (copy), attachImage (upval)
					return readBackMutation(v1, p7, Id, p8, false, p9 ~= nil and p9.acceptModeratedText == true):andThen(function(Result)
						-- upvalues: ImageFile (upval), attachImage (upval), v1 (upval), p7 (upval)
						if ImageFile == nil then
							return Result
						else
							return attachImage(v1, p7, Result, ImageFile, "The subscription fields were updated", "Retry only the image.")
						end
					end)
				end)))
			end
		end,
		uploadImage = uploadImage,
		activate = function(p10, Id)
			-- upvalues: withMutationPreflight (copy), DeveloperSubscriptionTypesModule (upval), PromiseModule (upval), runMutation (copy), FetchDeveloperSubscriptionModule (upval), Data (copy), verifyRead (copy), tokenBoundGet (copy), reconcileMutation (copy)
			return reconcileMutation(p10, (withMutationPreflight(p10, Id, function(p11, Cause)
				-- upvalues: DeveloperSubscriptionTypesModule (upval), PromiseModule (upval), Id (copy), runMutation (upval), FetchDeveloperSubscriptionModule (upval), p10 (copy), Data (upval), verifyRead (upval), tokenBoundGet (upval)
				if Cause.productStatusType == DeveloperSubscriptionTypesModule.ProductStatusType.Inactive or Cause.productStatusType == DeveloperSubscriptionTypesModule.ProductStatusType.OffSale then
					return runMutation(p11, Id, function()
						-- upvalues: FetchDeveloperSubscriptionModule (upval), p10 (upval), Id (upval), Data (upval)
						return FetchDeveloperSubscriptionModule.activate(p10, Id, Data)
					end):andThen(function()
						-- upvalues: verifyRead (upval), p11 (copy), tokenBoundGet (upval), p10 (upval), Id (upval), DeveloperSubscriptionTypesModule (upval)
						return verifyRead(p11, function()
							-- upvalues: tokenBoundGet (upval), p11 (upval), p10 (upval), Id (upval)
							return tokenBoundGet(p11, p10, Id)
						end, function(p12): boolean
							-- upvalues: DeveloperSubscriptionTypesModule (upval)
							return p12.productStatusType == DeveloperSubscriptionTypesModule.ProductStatusType.Active
						end, "the subscription did not become active", Id)
					end)
				else
					return PromiseModule.reject({
						outcome = "failed",
						errorMessage = "The Developer Subscription request was rejected: only an inactive or off-sale subscription can be activated.",
						subscription = if Id == nil then nil else { id = Id },
						cause = Cause
					})
				end
			end)))
		end,
		deactivate = function(p10, Id, p11)
			-- upvalues: PromiseModule (upval), withMutationPreflight (copy), DeveloperSubscriptionTypesModule (upval), runMutation (copy), FetchDeveloperSubscriptionModule (upval), Data (copy), verifyRead (copy), tokenBoundGet (copy), reconcileMutation (copy)
			if typeof(p11) == "boolean" then
				return reconcileMutation(p10, (withMutationPreflight(p10, Id, function(p12, Cause)
					-- upvalues: p11 (copy), DeveloperSubscriptionTypesModule (upval), PromiseModule (upval), Id (copy), runMutation (upval), FetchDeveloperSubscriptionModule (upval), p10 (copy), Data (upval), verifyRead (upval), tokenBoundGet (upval)
					if not p11 and Cause.productStatusType == DeveloperSubscriptionTypesModule.ProductStatusType.OffSale then
						return PromiseModule.resolve(Cause)
					elseif Cause.productStatusType == DeveloperSubscriptionTypesModule.ProductStatusType.Active or p11 and Cause.productStatusType == DeveloperSubscriptionTypesModule.ProductStatusType.OffSale then
						return runMutation(p12, Id, function()
							-- upvalues: FetchDeveloperSubscriptionModule (upval), p10 (upval), Id (upval), p11 (upval), Data (upval)
							return FetchDeveloperSubscriptionModule.deactivate(p10, Id, p11, Data)
						end):andThen(function()
							-- upvalues: verifyRead (upval), p12 (copy), tokenBoundGet (upval), p10 (upval), Id (upval), p11 (upval), DeveloperSubscriptionTypesModule (upval)
							return verifyRead(p12, function()
								-- upvalues: tokenBoundGet (upval), p12 (upval), p10 (upval), Id (upval)
								return tokenBoundGet(p12, p10, Id)
							end, function(p13): boolean
								-- upvalues: p11 (upval), DeveloperSubscriptionTypesModule (upval)
								return if p11 then p13.productStatusType == DeveloperSubscriptionTypesModule.ProductStatusType.ToBeDeactivated or p13.productStatusType == DeveloperSubscriptionTypesModule.ProductStatusType.Inactive else p13.productStatusType == DeveloperSubscriptionTypesModule.ProductStatusType.OffSale
							end, if p11 then "the subscription did not begin deactivation" else "the subscription did not go off sale", Id)
						end)
					else
						return PromiseModule.reject({
							outcome = "failed",
							errorMessage = "The Developer Subscription request was rejected: the subscription cannot be deactivated from its current state.",
							subscription = if Id == nil then nil else { id = Id },
							cause = Cause
						})
					end
				end)))
			else
				return PromiseModule.reject({
					outcome = "failed",
					errorMessage = "The Developer Subscription request was rejected: cancelRenewals must be chosen explicitly.",
					cause = nil,
					subscription = if Id == nil then nil else { id = Id }
				})
			end
		end,
		delete = function(p10, Id)
			-- upvalues: withMutationPreflight (copy), DeveloperSubscriptionTypesModule (upval), PromiseModule (upval), failedError (copy), runMutation (copy), FetchDeveloperSubscriptionModule (upval), Data (copy), tokenBoundGet (copy), Frozen (upval), Flag (ref), Generation (ref), GetLocalPlayerUserId (copy), StatusCodes (upval), reconcileMutation (copy), isTokenCurrent (copy), currentTokenError (copy)
			return reconcileMutation(p10, (withMutationPreflight(p10, Id, function(p11, Cause)
				-- upvalues: DeveloperSubscriptionTypesModule (upval), PromiseModule (upval), failedError (upval), Id (copy), runMutation (upval), FetchDeveloperSubscriptionModule (upval), p10 (copy), Data (upval), tokenBoundGet (upval), Frozen (upval), Flag (upval), Generation (upval), GetLocalPlayerUserId (upval), StatusCodes (upval), isTokenCurrent (upval), currentTokenError (upval)
				if Cause.productStatusType == DeveloperSubscriptionTypesModule.ProductStatusType.Inactive then
					return runMutation(p11, Id, function()
						-- upvalues: FetchDeveloperSubscriptionModule (upval), p10 (upval), Id (upval), Data (upval)
						return FetchDeveloperSubscriptionModule.delete(p10, Id, Data)
					end):andThen(function()
						-- upvalues: tokenBoundGet (upval), p11 (copy), p10 (upval), Id (upval), DeveloperSubscriptionTypesModule (upval), PromiseModule (upval), Frozen (upval), Flag (upval), Generation (upval), GetLocalPlayerUserId (upval), StatusCodes (upval), isTokenCurrent (upval), currentTokenError (upval)
						return tokenBoundGet(p11, p10, Id):andThen(function(Result)
							-- upvalues: DeveloperSubscriptionTypesModule (upval), PromiseModule (upval), Id (upval)
							if Result.productStatusType == DeveloperSubscriptionTypesModule.ProductStatusType.ToBeDeleted or Result.productStatusType == DeveloperSubscriptionTypesModule.ProductStatusType.Deleted then
								return Result
							else
								return PromiseModule.reject({
									outcome = "unverified",
									errorMessage = "The Developer Subscription request could not be confirmed: the subscription did not enter a deletion state. Do not automatically retry the write; inspect existing subscriptions first.",
									cause = nil,
									subscription = Result or (if Id == nil then nil else { id = Id })
								})
							end
						end, function(Cause)
							-- upvalues: Frozen (upval), p11 (upval), Flag (upval), Generation (upval), GetLocalPlayerUserId (upval), PromiseModule (upval), Id (upval), StatusCodes (upval), isTokenCurrent (upval), currentTokenError (upval)
							if Cause ~= Frozen then
								if currentTokenError(p11) == nil then
									if typeof(Cause) == "table" and Cause.responseCode == StatusCodes.NOT_FOUND then
										return nil
									else
										return PromiseModule.reject({
											outcome = "unverified",
											errorMessage = "The Developer Subscription request could not be confirmed: the deletion readback failed. Do not automatically retry the write; inspect existing subscriptions first.",
											subscription = if Id == nil then nil else { id = Id },
											cause = Cause
										})
									end
								end
							end
							return PromiseModule.reject({
								outcome = "unverified",
								errorMessage = "The Developer Subscription request could not be confirmed: the local user changed during deletion readback. Do not automatically retry the write; inspect existing subscriptions first.",
								subscription = if Id == nil then nil else { id = Id },
								cause = Cause
							})
						end)
					end)
				else
					return PromiseModule.reject((failedError(Id, if Cause.productStatusType == DeveloperSubscriptionTypesModule.ProductStatusType.ToBeDeactivated then "Wait for the subscription to become inactive before deleting it" else "Deactivate the subscription and wait for it to become inactive before deleting it", Cause)))
				end
			end)))
		end,
		clear = function()
			-- upvalues: SingleEntityResolverModule (copy)
			SingleEntityResolverModule.clear()
		end,
		dispose = function()
			-- upvalues: Flag (ref), Generation (ref), Callback (copy), SingleEntityResolverModule (copy)
			Flag = true
			Generation += 1
			Callback()
			SingleEntityResolverModule.dispose()
		end
	}
end