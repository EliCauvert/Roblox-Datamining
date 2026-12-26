-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local _ = require(Parent.Signals)
local PromiseModule = require(Parent.Promise)
local _ = require(Parent.HttpClient)
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local CreateDataCacheModule = require(DataHydration.createDataCache)
local CreateDataResolverModule = require(DataHydration.createDataResolver)
local _ = require(DataHydration.DataHydrationTypes)
local UserSettingsRequestsModule = require(script.Parent.userSettingsRequests)
local _ = require(script.Parent.UserSettingsStoreTypes)

local function resolveLocalUserId(p1)
	-- upvalues: LocalUserIdStore (copy)
	return LocalUserIdStore.getCurrentUserId(p1)
end

return function(p1)
	-- upvalues: CreateDataCacheModule (copy), CreateDataResolverModule (copy), UserSettingsRequestsModule (copy), resolveLocalUserId (copy), LocalUserIdStore (copy), PromiseModule (copy)
	local Data = { network = (p1 or {}).network }
	local DataCacheModule = CreateDataCacheModule()
	local DataResolverModule = CreateDataResolverModule({
		supportsMultiGet = false,
		cache = DataCacheModule,
		fetchFn = function(_, _)
			-- upvalues: UserSettingsRequestsModule (upval), Data (copy)
			return UserSettingsRequestsModule.fetchSettingsAndOptions(Data)
		end
	})
	
	local function writeAccountThemeToCache(CurrentUserId, CurrentValue) --[[ Line: 74 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: DataCacheModule (copy)
		DataCacheModule.updateItem(CurrentUserId, { accountTheme = { currentValue = CurrentValue } })
	end
	
	return {
		getAndFetchUserSettings = function(p2)
			-- upvalues: DataResolverModule (copy), resolveLocalUserId (upval)
			return DataResolverModule.getAndFetchItem(resolveLocalUserId(p2))
		end,
		getUserSettings = function(p2)
			-- upvalues: DataResolverModule (copy), resolveLocalUserId (upval)
			return DataResolverModule.getCachedItem(resolveLocalUserId(p2))
		end,
		fetchUserSettings = function()
			-- upvalues: DataResolverModule (copy), resolveLocalUserId (upval)
			return DataResolverModule.fetchItem(resolveLocalUserId(false))
		end,
		getAccountTheme = function(p2)
			-- upvalues: DataResolverModule (copy), resolveLocalUserId (upval)
			local DataResult = DataResolverModule.getCachedItem(resolveLocalUserId(p2)).data(p2)
			local AccountTheme = DataResult and DataResult.accountTheme
			
			return AccountTheme and AccountTheme.currentValue
		end,
		getAndFetchAccountTheme = function(p2)
			-- upvalues: DataResolverModule (copy), resolveLocalUserId (upval)
			local DataResult = DataResolverModule.getAndFetchItem(resolveLocalUserId(p2)).data(p2)
			local AccountTheme = DataResult and DataResult.accountTheme
			
			return AccountTheme and AccountTheme.currentValue
		end,
		getAccountThemeStatus = function(p2)
			-- upvalues: DataResolverModule (copy), resolveLocalUserId (upval)
			return DataResolverModule.getCachedItem(resolveLocalUserId(p2)).status(p2)
		end,
		updateAccountTheme = function(AccountTheme)
			-- upvalues: LocalUserIdStore (upval), DataResolverModule (copy), resolveLocalUserId (upval), DataCacheModule (copy), UserSettingsRequestsModule (upval), Data (copy), PromiseModule (upval), writeAccountThemeToCache (copy)
			local CurrentUserId = LocalUserIdStore.getCurrentUserId(false)
			local DataResult = DataResolverModule.getCachedItem(resolveLocalUserId(false)).data(false)
			local AccountTheme1 = DataResult and DataResult.accountTheme
			local CurrentValue = AccountTheme1 and AccountTheme1.currentValue
			writeAccountThemeToCache(CurrentUserId, AccountTheme)
			
			return UserSettingsRequestsModule.postUserSettings({ accountTheme = AccountTheme }, Data):catch(function(Err)
				-- upvalues: LocalUserIdStore (upval), CurrentUserId (copy), PromiseModule (upval), CurrentValue (copy), DataCacheModule (upval), DataResolverModule (upval), resolveLocalUserId (upval), writeAccountThemeToCache (upval)
				if LocalUserIdStore.getCurrentUserId(false) ~= CurrentUserId then
					return PromiseModule.reject(Err)
				end
				if CurrentValue == nil then
					local _ = DataResolverModule.fetchItem(resolveLocalUserId(false))
				else
					writeAccountThemeToCache(CurrentUserId, CurrentValue)
				end
				return PromiseModule.reject(Err)
			end)
		end,
		clear = DataResolverModule.clear,
		dispose = DataResolverModule.dispose
	}
end