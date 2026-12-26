-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 13.6ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local _ = require(Parent.HttpClient)
local StatusCodes = require(Parent.Http).StatusCodes
local PromiseModule = require(Parent.Promise)
local CreateSingleEntityResolverModule = require(DataHydration.createSingleEntityResolver)
local FFlagDataHydrationPreserveIncompleteCatalogResultsModule = require(DataHydration.Flags.FFlagDataHydrationPreserveIncompleteCatalogResults)
local FFlagBuildExperienceMonetizationManageKindsModule = require(DataHydration.Flags.FFlagBuildExperienceMonetizationManageKinds)
local DataHydrationUtilsModule = require(DataHydration.DataHydrationUtils)
local IncompleteListCodeModule = require(script.Parent.incompleteListCode)
local FetchGamePassConfigModule = require(script.Parent.fetchGamePassConfig)
local IsManagedPricingEnabledModule = require(script.Parent.isManagedPricingEnabled)
local _ = require(script.Parent.GamePassConfigTypes)
local Frozen = table.freeze({
	errorMessage = "The local user changed while the Game Pass request was running"
})

return function(p1)
	-- upvalues: DataHydrationUtilsModule (copy), FetchGamePassConfigModule (copy), FFlagDataHydrationPreserveIncompleteCatalogResultsModule (copy), IncompleteListCodeModule (copy), PromiseModule (copy), CreateSingleEntityResolverModule (copy), Frozen (copy), FFlagBuildExperienceMonetizationManageKindsModule (copy), StatusCodes (copy), IsManagedPricingEnabledModule (copy)
	local p2 = p1 or {}
	local Data = { network = p2.network, baseUrl = p2.baseUrl }
	local GetLocalPlayerUserId = p2.getLocalPlayerUserId or DataHydrationUtilsModule.getLocalPlayerUserId
	local ObserveLocalPlayerUserId = p2.observeLocalPlayerUserId or DataHydrationUtilsModule.observeLocalPlayerUserId
	local Flag = false
	local Generation = 0
	local SingleEntityResolverModule = CreateSingleEntityResolverModule(function(p3)
		-- upvalues: FetchGamePassConfigModule (upval), Data (copy), FFlagDataHydrationPreserveIncompleteCatalogResultsModule (upval), IncompleteListCodeModule (upval), PromiseModule (upval)
		local ListResult = FetchGamePassConfigModule.list(p3, Data)
		
		if FFlagDataHydrationPreserveIncompleteCatalogResultsModule then
			return ListResult:catch(function(Err)
				-- upvalues: IncompleteListCodeModule (upval), PromiseModule (upval)
				if typeof(Err) == "table" and Err.code == IncompleteListCodeModule then
					return {
						isIncomplete = true,
						gamePasses = Err.gamePasses,
						nextPageToken = Err.nextPageToken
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
	
	local function verificationError(GamePass, p3, Cause)
		return {
			outcome = "unverified",
			errorMessage = (if GamePass == nil then `The Game Pass request could not be verified: {p3}. ` else `Game pass {GamePass.gamePassId} could not be verified: {p3}. `) .. "Inspect the existing game pass before retrying. Do not create another game pass.",
			gamePass = GamePass,
			cause = Cause
		}
	end
	
	local function failedError(GamePassId, ErrorMessage, Cause)
		return {
			outcome = "failed",
			errorMessage = `The Game Pass request was rejected: {ErrorMessage}.`,
			gamePass = if GamePassId == nil then nil else { gamePassId = GamePassId },
			cause = Cause
		}
	end
	
	local function captureMutationToken(GamePassId)
		-- upvalues: GetLocalPlayerUserId (copy), Generation (ref)
		local LocalPlayerUserId = GetLocalPlayerUserId()
		
		if LocalPlayerUserId == nil then
			return nil, {
				outcome = "failed",
				errorMessage = "The Game Pass request was rejected: a signed-in local user is required.",
				cause = nil,
				gamePass = if GamePassId == nil then nil else { gamePassId = GamePassId }
			}
		else
			return { generation = Generation, userId = LocalPlayerUserId }, nil
		end
	end
	
	local function currentTokenError(p3) --[[ Line: 137 | Recovered 7 calls inlined by the compiler ]]
		-- upvalues: Flag (ref), Generation (ref), GetLocalPlayerUserId (copy), Frozen (upval)
		return if Flag or p3.generation ~= Generation or p3.userId ~= GetLocalPlayerUserId() then Frozen else nil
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
	
	local function mutationResult(Promise, GamePassId)
		-- upvalues: StatusCodes (upval), PromiseModule (upval), failedError (copy)
		return Promise:catch(function(Err)
			-- upvalues: StatusCodes (upval), PromiseModule (upval), failedError (upval), GamePassId (copy)
			if typeof(Err) == "table" and Err.responseCode ~= nil and StatusCodes.BAD_REQUEST <= Err.responseCode and Err.responseCode < StatusCodes.INTERNAL_SERVER_ERROR and Err.responseCode ~= StatusCodes.REQUEST_TIMEOUT then
				return PromiseModule.reject((failedError(GamePassId, Err.errorMessage or "the service rejected the write", Err)))
			else
				local Data = if GamePassId == nil then nil else { gamePassId = GamePassId }
				
				return PromiseModule.reject({
					outcome = "unverified",
					errorMessage = (if Data == nil then "The Game Pass request could not be verified: the write outcome is unknown. " else `Game pass {Data.gamePassId} could not be verified: the write outcome is unknown. `) .. "Inspect the existing game pass before retrying. Do not create another game pass.",
					gamePass = Data,
					cause = Err
				})
			end
		end)
	end
	
	local function runMutation(p3, GamePassId, Callback)
		-- upvalues: Flag (ref), Generation (ref), GetLocalPlayerUserId (copy), Frozen (upval), PromiseModule (upval), failedError (copy), StatusCodes (upval), currentTokenError (copy)
		local CurrentTokenErrorResult = currentTokenError(p3)
		
		if CurrentTokenErrorResult == nil then
			return Callback():catch(function(Err)
				-- upvalues: StatusCodes (upval), PromiseModule (upval), failedError (upval), GamePassId (copy)
				if typeof(Err) == "table" and Err.responseCode ~= nil and StatusCodes.BAD_REQUEST <= Err.responseCode and Err.responseCode < StatusCodes.INTERNAL_SERVER_ERROR and Err.responseCode ~= StatusCodes.REQUEST_TIMEOUT then
					return PromiseModule.reject((failedError(GamePassId, Err.errorMessage or "the service rejected the write", Err)))
				else
					local Data = if GamePassId == nil then nil else { gamePassId = GamePassId }
					
					return PromiseModule.reject({
						outcome = "unverified",
						errorMessage = (if Data == nil then "The Game Pass request could not be verified: the write outcome is unknown. " else `Game pass {Data.gamePassId} could not be verified: the write outcome is unknown. `) .. "Inspect the existing game pass before retrying. Do not create another game pass.",
						gamePass = Data,
						cause = Err
					})
				end
			end):andThen(function(Result)
				-- upvalues: p3 (copy), Flag (upval), Generation (upval), GetLocalPlayerUserId (upval), Frozen (upval), GamePassId (copy), PromiseModule (upval), currentTokenError (upval)
				local CurrentTokenErrorResult = currentTokenError(p3)
				
				if CurrentTokenErrorResult == nil then
					return Result
				else
					local Result1 = if typeof(Result) == "table" and typeof(Result.gamePassId) == "number" then Result elseif GamePassId == nil then nil else { gamePassId = GamePassId }
					
					return PromiseModule.reject({
						outcome = "unverified",
						errorMessage = (if Result1 == nil then "The Game Pass request could not be verified: the local user changed after the write. " else `Game pass {Result1.gamePassId} could not be verified: the local user changed after the write. `) .. "Inspect the existing game pass before retrying. Do not create another game pass.",
						gamePass = Result1,
						cause = CurrentTokenErrorResult
					})
				end
			end)
		else
			return PromiseModule.reject((failedError(GamePassId, CurrentTokenErrorResult.errorMessage, CurrentTokenErrorResult)))
		end
	end
	
	local function tokenBoundGet(p3, p4, GamePassId)
		-- upvalues: Flag (ref), Generation (ref), GetLocalPlayerUserId (copy), Frozen (upval), PromiseModule (upval), FetchGamePassConfigModule (upval), Data (copy), currentTokenError (copy)
		local CurrentTokenErrorResult = currentTokenError(p3)
		
		if CurrentTokenErrorResult == nil then
			return FetchGamePassConfigModule.get(p4, GamePassId, Data):andThen(function(Result)
				-- upvalues: p3 (copy), Flag (upval), Generation (upval), GetLocalPlayerUserId (upval), Frozen (upval), PromiseModule (upval), currentTokenError (upval)
				local CurrentTokenErrorResult = currentTokenError(p3)
				
				return if CurrentTokenErrorResult == nil then Result else PromiseModule.reject(CurrentTokenErrorResult)
			end)
		else
			return PromiseModule.reject(CurrentTokenErrorResult)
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
	
	local function readBackMutation(p3, p4, GamePassId, IconAssetId, IconAssetId1, IsForSale, p5, IsAcceptModeratedText)
		-- upvalues: tokenBoundGet (copy), PromiseModule (upval), IsManagedPricingEnabledModule (upval), Frozen (upval), Flag (ref), Generation (ref), GetLocalPlayerUserId (copy), currentTokenError (copy)
		return tokenBoundGet(p3, p4, GamePassId):andThen(function(Result)
			-- upvalues: IconAssetId (copy), PromiseModule (upval), IconAssetId1 (copy), IsForSale (copy), p5 (copy), IsAcceptModeratedText (copy), IsManagedPricingEnabledModule (upval)
			if IconAssetId ~= nil and Result.iconAssetId ~= IconAssetId then
				return PromiseModule.reject({
					outcome = "unverified",
					cause = nil,
					errorMessage = (if Result == nil then "The Game Pass request could not be verified: the stored icon did not match the returned icon. " else `Game pass {Result.gamePassId} could not be verified: the stored icon did not match the returned icon. `) .. "Inspect the existing game pass before retrying. Do not create another game pass.",
					gamePass = Result
				})
			end
			if IconAssetId1 ~= nil and (Result.iconAssetId == nil or Result.iconAssetId <= 0 or Result.iconAssetId == IconAssetId1) then
				return PromiseModule.reject({
					outcome = "unverified",
					cause = nil,
					errorMessage = (if Result == nil then "The Game Pass request could not be verified: the replacement image is not visible yet. " else `Game pass {Result.gamePassId} could not be verified: the replacement image is not visible yet. `) .. "Inspect the existing game pass before retrying. Do not create another game pass.",
					gamePass = Result
				})
			end
			if IsForSale ~= nil and Result.isForSale ~= IsForSale then
				return PromiseModule.reject({
					outcome = "unverified",
					cause = nil,
					errorMessage = (if Result == nil then "The Game Pass request could not be verified: the sale state does not match the requested state. " else `Game pass {Result.gamePassId} could not be verified: the sale state does not match the requested state. `) .. "Inspect the existing game pass before retrying. Do not create another game pass.",
					gamePass = Result
				})
			end
			if p5 ~= nil then
				for _, Value in { "name", "description" } do
					if not IsAcceptModeratedText and p5[Value] ~= nil and Result[Value] ~= p5[Value] then
						local RejectFunction = PromiseModule.reject
						local Message: string = `the stored {Value} does not match the request`
						
						return RejectFunction({
							outcome = "unverified",
							cause = nil,
							errorMessage = (if Result == nil then `The Game Pass request could not be verified: {Message}. ` else `Game pass {Result.gamePassId} could not be verified: {Message}. `) .. "Inspect the existing game pass before retrying. Do not create another game pass.",
							gamePass = Result
						})
					end
				end
				if p5.isManagedPricingEnabled ~= nil and IsManagedPricingEnabledModule(Result) ~= p5.isManagedPricingEnabled then
					return PromiseModule.reject({
						outcome = "unverified",
						cause = nil,
						errorMessage = (if Result == nil then "The Game Pass request could not be verified: the stored isManagedPricingEnabled does not match the request. " else `Game pass {Result.gamePassId} could not be verified: the stored isManagedPricingEnabled does not match the request. `) .. "Inspect the existing game pass before retrying. Do not create another game pass.",
						gamePass = Result
					})
				end
				local PriceInformation = Result.priceInformation
				
				if p5.priceInRobux ~= nil and (PriceInformation == nil or PriceInformation.defaultPriceInRobux ~= p5.priceInRobux) then
					return PromiseModule.reject({
						outcome = "unverified",
						cause = nil,
						errorMessage = (if Result == nil then "The Game Pass request could not be verified: the stored price does not match the request. " else `Game pass {Result.gamePassId} could not be verified: the stored price does not match the request. `) .. "Inspect the existing game pass before retrying. Do not create another game pass.",
						gamePass = Result
					})
				end
			end
			return Result
		end, function(Cause)
			-- upvalues: Frozen (upval), p3 (copy), Flag (upval), Generation (upval), GetLocalPlayerUserId (upval), PromiseModule (upval), GamePassId (copy), currentTokenError (upval)
			if Cause == Frozen or currentTokenError(p3) ~= nil then
				local GamePass = { gamePassId = GamePassId }
				
				return PromiseModule.reject({
					outcome = "unverified",
					errorMessage = (if GamePass == nil then "The Game Pass request could not be verified: the local user changed during readback. " else `Game pass {GamePass.gamePassId} could not be verified: the local user changed during readback. `) .. "Inspect the existing game pass before retrying. Do not create another game pass.",
					gamePass = GamePass,
					cause = Cause
				})
			else
				local GamePass = { gamePassId = GamePassId }
				
				return PromiseModule.reject({
					outcome = "unverified",
					errorMessage = (if GamePass == nil then "The Game Pass request could not be verified: the readback failed. " else `Game pass {GamePass.gamePassId} could not be verified: the readback failed. `) .. "Inspect the existing game pass before retrying. Do not create another game pass.",
					gamePass = GamePass,
					cause = Cause
				})
			end
		end)
	end
	
	local function update(p6, GamePassId, p7, p8)
		-- upvalues: GetLocalPlayerUserId (copy), Generation (ref), PromiseModule (upval), runMutation (copy), FetchGamePassConfigModule (upval), Data (copy), readBackMutation (copy), tokenBoundGet (copy), Frozen (upval), Flag (ref), failedError (copy), reconcileMutation (copy), currentTokenError (copy)
		local LocalPlayerUserId = GetLocalPlayerUserId()
		local v1 = nil
		local Data1 = nil
		
		if LocalPlayerUserId == nil then
			v1 = nil
			Data1 = {
				outcome = "failed",
				errorMessage = "The Game Pass request was rejected: a signed-in local user is required.",
				cause = nil,
				gamePass = if GamePassId == nil then nil else { gamePassId = GamePassId }
			}
		else
			v1 = { generation = Generation, userId = LocalPlayerUserId }
			Data1 = nil
		end
		if v1 == nil then
			return PromiseModule.reject(Data1)
		else
			local function mutate(IconAssetId)
				-- upvalues: runMutation (upval), v1 (copy), GamePassId (copy), FetchGamePassConfigModule (upval), p6 (copy), p7 (copy), Data (upval), readBackMutation (upval), p8 (copy)
				return runMutation(v1, GamePassId, function()
					-- upvalues: FetchGamePassConfigModule (upval), p6 (upval), GamePassId (upval), p7 (upval), Data (upval)
					return FetchGamePassConfigModule.update(p6, GamePassId, p7, Data)
				end):andThen(function()
					-- upvalues: readBackMutation (upval), v1 (upval), p6 (upval), GamePassId (upval), IconAssetId (copy), p7 (upval), p8 (upval)
					return readBackMutation(v1, p6, GamePassId, nil, IconAssetId, p7.isForSale, p7, p8 ~= nil and p8.acceptModeratedText == true)
				end)
			end
			
			return reconcileMutation(p6, if p7.imageFile == nil then mutate(nil) else tokenBoundGet(v1, p6, GamePassId):andThen(function(Result)
				-- upvalues: PromiseModule (upval), mutate (copy)
				if Result.iconAssetId == nil then
					return PromiseModule.reject({
						outcome = "failed",
						errorMessage = "The existing icon could not be read. No update was sent.",
						gamePass = Result
					})
				else
					return mutate(Result.iconAssetId)
				end
			end, function(Cause)
				-- upvalues: Frozen (upval), v1 (copy), Flag (upval), Generation (upval), GetLocalPlayerUserId (upval), PromiseModule (upval), failedError (upval), GamePassId (copy), currentTokenError (upval)
				if Cause == Frozen or currentTokenError(v1) ~= nil then
					return PromiseModule.reject((failedError(GamePassId, Frozen.errorMessage, Cause)))
				else
					return PromiseModule.reject((failedError(GamePassId, Cause.errorMessage or "the existing Game Pass could not be read before the update", Cause)))
				end
			end))
		end
	end
	
	return {
		getGamePasses = SingleEntityResolverModule.get,
		fetchGamePasses = SingleEntityResolverModule.fetch,
		refetchGamePasses = SingleEntityResolverModule.refetch,
		getAndFetchGamePasses = SingleEntityResolverModule.getAndFetch,
		getAccountResetGeneration = SingleEntityResolverModule.getAccountResetGeneration,
		list = function(p6)
			-- upvalues: FetchGamePassConfigModule (upval), Data (copy)
			return FetchGamePassConfigModule.list(p6, Data)
		end,
		get = function(p6, p7)
			-- upvalues: FetchGamePassConfigModule (upval), Data (copy)
			return FetchGamePassConfigModule.get(p6, p7, Data)
		end,
		batchGet = function(p6, p7)
			-- upvalues: PromiseModule (upval), FetchGamePassConfigModule (upval), Data (copy)
			if #p7 == 0 then
				return PromiseModule.resolve({ gamePasses = {} })
			else
				return FetchGamePassConfigModule.batchGet(p6, p7, Data)
			end
		end,
		create = function(p6, p7)
			-- upvalues: GetLocalPlayerUserId (copy), Generation (ref), PromiseModule (upval), runMutation (copy), FetchGamePassConfigModule (upval), Data (copy), readBackMutation (copy), reconcileMutation (copy)
			local LocalPlayerUserId = GetLocalPlayerUserId()
			local v1 = nil
			local Config = nil
			
			if LocalPlayerUserId == nil then
				v1 = nil
				Config = {
					outcome = "failed",
					errorMessage = "The Game Pass request was rejected: a signed-in local user is required.",
					gamePass = nil,
					cause = nil
				}
			else
				v1 = { generation = Generation, userId = LocalPlayerUserId }
				Config = nil
			end
			if v1 == nil then
				return PromiseModule.reject(Config)
			else
				return reconcileMutation(p6, (runMutation(v1, nil, function()
					-- upvalues: FetchGamePassConfigModule (upval), p6 (copy), p7 (copy), Data (upval)
					return FetchGamePassConfigModule.create(p6, p7, Data)
				end):andThen(function(Result)
					-- upvalues: p7 (copy), PromiseModule (upval), readBackMutation (upval), v1 (copy), p6 (copy)
					if p7.imageFile == nil or not (Result.iconAssetId == nil or Result.iconAssetId <= 0) then
						return readBackMutation(v1, p6, Result.gamePassId, if p7.imageFile == nil then nil else Result.iconAssetId, nil, p7.isForSale ~= nil and p7.isForSale, p7)
					else
						local GamePass = { gamePassId = Result.gamePassId }
						
						return PromiseModule.reject({
							outcome = "unverified",
							cause = nil,
							errorMessage = (if GamePass == nil then "The Game Pass request could not be verified: the API did not return an uploaded image asset ID. " else `Game pass {GamePass.gamePassId} could not be verified: the API did not return an uploaded image asset ID. `) .. "Inspect the existing game pass before retrying. Do not create another game pass.",
							gamePass = GamePass
						})
					end
				end)))
			end
		end,
		update = update,
		activate = function(p6, GamePassId)
			-- upvalues: update (copy)
			return update(p6, GamePassId, { isForSale = true })
		end,
		deactivate = function(p6, GamePassId)
			-- upvalues: update (copy)
			return update(p6, GamePassId, { isForSale = false })
		end,
		setArchived = function(p6, GamePassId, IsArchived)
			-- upvalues: GetLocalPlayerUserId (copy), Generation (ref), PromiseModule (upval), runMutation (copy), FetchGamePassConfigModule (upval), Data (copy), readBackMutation (copy), reconcileMutation (copy)
			local LocalPlayerUserId = GetLocalPlayerUserId()
			local v1 = nil
			local Data1 = nil
			
			if LocalPlayerUserId == nil then
				v1 = nil
				Data1 = {
					outcome = "failed",
					errorMessage = "The Game Pass request was rejected: a signed-in local user is required.",
					cause = nil,
					gamePass = if GamePassId == nil then nil else { gamePassId = GamePassId }
				}
			else
				v1 = { generation = Generation, userId = LocalPlayerUserId }
				Data1 = nil
			end
			if v1 == nil then
				return PromiseModule.reject(Data1)
			else
				return reconcileMutation(p6, (runMutation(v1, GamePassId, function()
					-- upvalues: FetchGamePassConfigModule (upval), p6 (copy), GamePassId (copy), IsArchived (copy), Data (upval)
					return FetchGamePassConfigModule.setArchived(p6, GamePassId, IsArchived, Data)
				end):andThen(function()
					-- upvalues: readBackMutation (upval), v1 (copy), p6 (copy), GamePassId (copy), PromiseModule (upval), IsArchived (copy)
					return readBackMutation(v1, p6, GamePassId):andThen(function(Result)
						-- upvalues: PromiseModule (upval), IsArchived (upval)
						if Result.isArchived == nil then
							return PromiseModule.reject({
								outcome = "unverified",
								cause = nil,
								errorMessage = (if Result == nil then "The Game Pass request could not be verified: archiving is not available for this account yet. " else `Game pass {Result.gamePassId} could not be verified: archiving is not available for this account yet. `) .. "Inspect the existing game pass before retrying. Do not create another game pass.",
								gamePass = Result
							})
						elseif Result.isArchived ~= IsArchived then
							return PromiseModule.reject({
								outcome = "unverified",
								cause = nil,
								errorMessage = (if Result == nil then "The Game Pass request could not be verified: the archive state is unchanged. " else `Game pass {Result.gamePassId} could not be verified: the archive state is unchanged. `) .. "Inspect the existing game pass before retrying. Do not create another game pass.",
								gamePass = Result
							})
						elseif IsArchived and Result.isForSale ~= false then
							return PromiseModule.reject({
								outcome = "unverified",
								cause = nil,
								errorMessage = (if Result == nil then "The Game Pass request could not be verified: the archived pass was not taken off sale. " else `Game pass {Result.gamePassId} could not be verified: the archived pass was not taken off sale. `) .. "Inspect the existing game pass before retrying. Do not create another game pass.",
								gamePass = Result
							})
						else
							return Result
						end
					end)
				end)))
			end
		end,
		removeFromInventory = function(GamePassId, GamePassId1)
			-- upvalues: GetLocalPlayerUserId (copy), Generation (ref), PromiseModule (upval), tokenBoundGet (copy), runMutation (copy), FetchGamePassConfigModule (upval), Data (copy), Frozen (upval), Flag (ref), failedError (copy), StatusCodes (upval), currentTokenError (copy)
			local LocalPlayerUserId = GetLocalPlayerUserId()
			local v2 = nil
			local Data1 = nil
			
			if LocalPlayerUserId == nil then
				v2 = nil
				Data1 = {
					outcome = "failed",
					errorMessage = "The Game Pass request was rejected: a signed-in local user is required.",
					cause = nil,
					gamePass = if GamePassId1 == nil then nil else { gamePassId = GamePassId1 }
				}
			else
				v2 = { generation = Generation, userId = LocalPlayerUserId }
				Data1 = nil
			end
			if v2 == nil then
				return PromiseModule.reject(Data1)
			else
				return tokenBoundGet(v2, GamePassId, GamePassId1):andThen(function()
					-- upvalues: runMutation (upval), v2 (copy), GamePassId1 (copy), FetchGamePassConfigModule (upval), Data (upval)
					return runMutation(v2, GamePassId1, function()
						-- upvalues: FetchGamePassConfigModule (upval), GamePassId1 (upval), Data (upval)
						return FetchGamePassConfigModule.removeFromInventory(GamePassId1, Data)
					end)
				end, function(Cause)
					-- upvalues: Frozen (upval), v2 (copy), Flag (upval), Generation (upval), GetLocalPlayerUserId (upval), PromiseModule (upval), failedError (upval), GamePassId1 (copy), StatusCodes (upval), currentTokenError (upval)
					if Cause == Frozen or currentTokenError(v2) ~= nil then
						return PromiseModule.reject((failedError(GamePassId1, Frozen.errorMessage, Cause)))
					else
						local IsNotResponseCodeMatch: boolean = typeof(Cause) == "table" and (Cause.responseCode ~= nil and (StatusCodes.BAD_REQUEST <= Cause.responseCode and Cause.responseCode < StatusCodes.INTERNAL_SERVER_ERROR and Cause.responseCode ~= StatusCodes.REQUEST_TIMEOUT))
						
						return PromiseModule.reject((failedError(GamePassId1, if IsNotResponseCodeMatch then "the game pass could not be found in this experience. Nothing was removed" else "the game pass could not be read before removing it. Nothing was removed; try again", Cause)))
					end
				end)
			end
		end,
		getSalesLimit = function(p7)
			-- upvalues: FetchGamePassConfigModule (upval), Data (copy)
			return FetchGamePassConfigModule.getSalesLimit(p7, Data)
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