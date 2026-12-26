-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local DataHydrationModule = require(Parent.DataHydration)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local FFlagAppChatUseSignalsForChatSettingsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForChatSettings)
local NewResult = require(AppChat.Logger):new(script.Name)
local DataStatus = DataHydrationModule.DataStatus

local function resolveLocalUserId(p1)
	-- upvalues: LocalUserIdStore (copy)
	return LocalUserIdStore.getCurrentUserId(p1)
end

local function createSessionFriendsChatMetadataStore()
	-- upvalues: SignalsModule (copy), DataStatus (copy), SignalsExperimentalModule (copy), NewResult (copy), AppChatNetworkingModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local Signal1, Signal2_1 = SignalsModule.createSignal(DataStatus.NotReady)
	local Signal3, Signal2_2 = SignalsModule.createSignal(0)
	local Data = { data = Signal, status = Signal1 }
	local Count = 0
	local Flag = false
	
	local function setResult(p1, p2)
		-- upvalues: SignalsExperimentalModule (upval), Signal2 (copy), Signal2_1 (copy)
		SignalsExperimentalModule.batch(function()
			-- upvalues: Signal2 (upval), p1 (copy), Signal2_1 (upval), p2 (copy)
			Signal2(p1)
			Signal2_1(p2)
		end)
	end
	
	local function ignorePendingResponse()
		-- upvalues: Count (ref), Flag (ref)
		Count += 1
		Flag = false
	end
	
	local function startFetch()
		-- upvalues: Count (ref), Flag (ref), Signal1 (copy), DataStatus (upval), Signal2_1 (copy), NewResult (upval), AppChatNetworkingModule (upval), SignalsExperimentalModule (upval), Signal2 (copy)
		Count += 1
		Flag = false
		local Count1: number = Count
		Flag = true
		
		if Signal1(false) == DataStatus.Failed then
			Signal2_1(DataStatus.NotReady)
		end
		local function onFetchFailed(Err)
			-- upvalues: Count1 (copy), Count (upval), Flag (upval), NewResult (upval), Signal2_1 (upval), DataStatus (upval)
			if Count1 == Count then
				Flag = false
				NewResult:warning(`Failed to fetch Friends Chat metadata: {tostring(Err)}`)
				Signal2_1(DataStatus.Failed)
			end
		end
		
		local Success, Result = pcall(AppChatNetworkingModule.http.GetMetadata)
		
		if Success then
			Result:andThen(function(Result)
				-- upvalues: Count1 (copy), Count (upval), Flag (upval), NewResult (upval), Signal2_1 (upval), DataStatus (upval), SignalsExperimentalModule (upval), Signal2 (upval)
				if Count1 ~= Count then return end
				if Result ~= nil and Result.responseBody ~= nil then
					Flag = false
					local ResponseBody = Result.responseBody
					local Ready = DataStatus.Ready
					SignalsExperimentalModule.batch(function()
						-- upvalues: Signal2 (upval), ResponseBody (copy), Signal2_1 (upval), Ready (copy)
						Signal2(ResponseBody)
						Signal2_1(Ready)
					end)
					
					return
				end
				if Count1 == Count then
					Flag = false
					NewResult:warning(`Failed to fetch Friends Chat metadata: {tostring("Missing Friends Chat metadata response body")}`)
					Signal2_1(DataStatus.Failed)
				end
			end):catch(onFetchFailed):finally(function()
				-- upvalues: Count1 (copy), Count (upval), Flag (upval)
				if Count1 == Count then
					Flag = false
				end
			end)
			
			return
		end
		if Count1 == Count then
			Flag = false
			NewResult:warning(`Failed to fetch Friends Chat metadata: {tostring(Result)}`)
			Signal2_1(DataStatus.Failed)
		end
	end
	
	return {
		getFriendsChatMetadata = function(p1)
			-- upvalues: Signal3 (copy), Flag (ref), Signal (copy), Signal1 (copy), DataStatus (upval), startFetch (copy), Data (copy)
			Signal3(p1)
			
			if not Flag and Signal(false) == nil and Signal1(false) == DataStatus.NotReady then
				startFetch()
			end
			return Data
		end,
		getCachedFriendsChatMetadata = function(_)
			-- upvalues: Data (copy)
			return Data
		end,
		fetchFriendsChatMetadata = function()
			-- upvalues: startFetch (copy), Data (copy)
			startFetch()
			
			return Data
		end,
		updateFriendsChatMetadata = function(p1)
			-- upvalues: Count (ref), Flag (ref), DataStatus (upval), SignalsExperimentalModule (upval), Signal2 (copy), Signal2_1 (copy)
			Count += 1
			Flag = false
			local Ready = DataStatus.Ready
			SignalsExperimentalModule.batch(function()
				-- upvalues: Signal2 (upval), p1 (copy), Signal2_1 (upval), Ready (copy)
				Signal2(p1)
				Signal2_1(Ready)
			end)
		end,
		clear = function()
			-- upvalues: Count (ref), Flag (ref), SignalsExperimentalModule (upval), Signal2 (copy), Signal2_1 (copy), DataStatus (upval), Signal2_2 (copy)
			Count += 1
			Flag = false
			SignalsExperimentalModule.batch(function()
				-- upvalues: Signal2 (upval), Signal2_1 (upval), DataStatus (upval), Signal2_2 (upval)
				Signal2(nil)
				Signal2_1(DataStatus.NotReady)
				Signal2_2(function(A: number): number
					return A + 1
				end)
			end)
		end,
		dispose = function()
			-- upvalues: Count (ref), Flag (ref), DataStatus (upval), SignalsExperimentalModule (upval), Signal2 (copy), Signal2_1 (copy)
			Count += 1
			Flag = false
			local NotReady = DataStatus.NotReady
			local v1 = nil
			SignalsExperimentalModule.batch(function()
				-- upvalues: Signal2 (upval), v1 (copy), Signal2_1 (upval), NotReady (copy)
				Signal2(v1)
				Signal2_1(NotReady)
			end)
		end
	}
end

return function()
	-- upvalues: FFlagAppChatUseSignalsForChatSettingsModule (copy), createSessionFriendsChatMetadataStore (copy), DataHydrationModule (copy), AppChatNetworkingModule (copy), NewResult (copy), resolveLocalUserId (copy), LocalUserIdStore (copy)
	if FFlagAppChatUseSignalsForChatSettingsModule then
		return (createSessionFriendsChatMetadataStore())
	else
		local DataCache = DataHydrationModule.createDataCache()
		local DataResolver = DataHydrationModule.createDataResolver({
			supportsMultiGet = false,
			cache = DataCache,
			fetchFn = function(_)
				-- upvalues: AppChatNetworkingModule (upval)
				return AppChatNetworkingModule.http.GetMetadata():andThen(function(Result)
					return Result.responseBody
				end)
			end,
			logError = function(p1)
				-- upvalues: NewResult (upval)
				NewResult:warning(`Failed to fetch Friends Chat metadata: {tostring(p1)}`)
			end
		})
		
		return {
			getFriendsChatMetadata = function(p1)
				-- upvalues: DataResolver (copy), resolveLocalUserId (upval)
				return DataResolver.getAndFetchItem(resolveLocalUserId(p1))
			end,
			getCachedFriendsChatMetadata = function(p1)
				-- upvalues: DataResolver (copy), resolveLocalUserId (upval)
				return DataResolver.getCachedItem(resolveLocalUserId(p1))
			end,
			fetchFriendsChatMetadata = function()
				-- upvalues: DataResolver (copy), resolveLocalUserId (upval)
				return DataResolver.fetchItem(resolveLocalUserId(false))
			end,
			updateFriendsChatMetadata = function(p1)
				-- upvalues: DataCache (copy), LocalUserIdStore (upval)
				DataCache.replaceItem(LocalUserIdStore.getCurrentUserId(false), p1)
			end,
			clear = DataResolver.clear,
			dispose = DataResolver.dispose
		}
	end
end