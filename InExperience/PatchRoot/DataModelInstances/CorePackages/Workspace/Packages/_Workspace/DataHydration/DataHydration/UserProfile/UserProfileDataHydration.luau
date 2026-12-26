-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.1ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local CreateDataCacheModule = require(DataHydration.createDataCache)
local DataHydrationTypesModule = require(DataHydration.DataHydrationTypes)
local SignalsModule = require(Parent.Signals)
local GetLocalPlayerUserIdFunction = require(DataHydration.DataHydrationUtils).getLocalPlayerUserId
local ObserveLocalPlayerUserIdFunction = require(DataHydration.DataHydrationUtils).observeLocalPlayerUserId
local UserProfileNamesRetryCount = game:DefineFastInt("UserProfileNamesRetryCount", 3)
local DataCacheModule = CreateDataCacheModule()
local Tbl = {}
local LocalPlayerUserId = GetLocalPlayerUserIdFunction()
game:GetService("Players"):GetPropertyChangedSignal("LocalPlayer"):Connect(function()
	-- upvalues: GetLocalPlayerUserIdFunction (copy), LocalPlayerUserId (ref), Tbl (copy)
	local LocalPlayerUserId1 = GetLocalPlayerUserIdFunction()
	
	if LocalPlayerUserId1 ~= LocalPlayerUserId then
		LocalPlayerUserId = LocalPlayerUserId1
		table.clear(Tbl)
	end
end)
local v1 = nil
local Tbl1 = {}
local Tbl2 = {}
local Count = 0

local function getNamesStatusCache()
	-- upvalues: v1 (ref), CreateDataCacheModule (copy), ObserveLocalPlayerUserIdFunction (copy), Count (ref), Tbl1 (copy), Tbl2 (copy)
	if v1 == nil then
		local DataCacheModule = CreateDataCacheModule(nil, nil, { observeLocalUser = false })
		v1 = DataCacheModule
		ObserveLocalPlayerUserIdFunction(function()
			-- upvalues: Count (upval), Tbl1 (upval), Tbl2 (upval), DataCacheModule (copy)
			Count += 1
			table.clear(Tbl1)
			table.clear(Tbl2)
			DataCacheModule.clear()
		end)
	end
	return v1
end

local UserProfileStore = nil

local function getUserProfileStore() --[[ Line: 118 | Recovered 7 calls inlined by the compiler ]]
	-- upvalues: UserProfileStore (ref), Parent (copy)
	if not UserProfileStore then
		UserProfileStore = require(Parent.UserProfiles.Stores).UserProfileStore
	end
	return UserProfileStore
end

local function getProfileModel(p1) --[[ Line: 125 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: UserProfileStore (ref), Parent (copy), getUserProfileStore (copy)
	return (getUserProfileStore().get().getProfileByUserId(p1))
end

local function getStatusAndFetch(p1)
	-- upvalues: DataCacheModule (copy), UserProfileStore (ref), Parent (copy), getUserProfileStore (copy)
	local Item, Item2 = DataCacheModule.getItem(p1)
	
	if Item2 then
		getUserProfileStore().get().fetchNamesByUserIds({ p1 }, function(p2)
			-- upvalues: DataCacheModule (upval), p1 (copy)
			if p2.status == "success" then
				DataCacheModule.replaceItem(p1, true)
				
				return
			end
			if p2.status == "failed" then
				DataCacheModule.markItemsAsFailed({ p1 })
			end
		end)
	end
	return Item, Item2
end

local function resolveUserProfileField(p1, p2, p3)
	if p2 == "userId" then
		return (tonumber(p1.userId))
	elseif p2 == "username" then
		return p1.names.getUsername(p3)
	elseif p2 == "displayName" then
		return p1.names.getDisplayName(p3)
	else
		return if p2 == "isVerified" then if p1.getIsVerified == nil then nil else p1.getIsVerified(p3) else nil
	end
end

local function fetchNamesWithRetries(Key, p1, Count1)
	-- upvalues: Count (ref), Tbl2 (copy), UserProfileStore (ref), Parent (copy), getNamesStatusCache (copy), UserProfileNamesRetryCount (copy), fetchNamesWithRetries (copy), getUserProfileStore (copy)
	if Count1 ~= Count then return end
	Tbl2[Key] = true
	getUserProfileStore().get().fetchNamesByUserIds({ Key }, function(p2)
		-- upvalues: Count1 (copy), Count (upval), Tbl2 (upval), Key (copy), getNamesStatusCache (upval), p1 (copy), UserProfileNamesRetryCount (upval), fetchNamesWithRetries (upval)
		if Count1 ~= Count then return end
		if p2.status == "success" then
			Tbl2[Key] = nil
			getNamesStatusCache().replaceItem(Key, true)
			
			return
		end
		if p2.status == "failed" then
			if p1 < UserProfileNamesRetryCount then
				task.delay(2 ^ p1 + math.random(), fetchNamesWithRetries, Key, p1 + 1, Count1)
				
				return
			end
			Tbl2[Key] = nil
			getNamesStatusCache().markItemsAsFailed({ Key })
		end
	end)
end

local function getAndFetchUserNames(p1)
	-- upvalues: Tbl1 (copy), SignalsModule (copy), getNamesStatusCache (copy), Tbl2 (copy), fetchNamesWithRetries (copy), Count (ref), DataHydrationTypesModule (copy), UserProfileStore (ref), Parent (copy), getUserProfileStore (copy), getProfileModel (copy)
	local Text = tostring(p1)
	local Entry = Tbl1[Text]
	
	if Entry == nil then
		local Computed = SignalsModule.createComputed(function(p2)
			-- upvalues: getNamesStatusCache (upval), Text (copy), Tbl2 (upval), fetchNamesWithRetries (upval), Count (upval)
			local Item, Item2 = getNamesStatusCache().getItem(Text)
			
			if Item2 and not Tbl2[Text] then
				fetchNamesWithRetries(Text, 0, Count)
			end
			return Item.status(p2)
		end)
		local Data = {
			names = SignalsModule.createComputed(function(p2)
				-- upvalues: Computed (copy), DataHydrationTypesModule (upval), Text (copy), UserProfileStore (upval), Parent (upval), getUserProfileStore (upval), getProfileModel (upval)
				if Computed(p2) ~= DataHydrationTypesModule.DataStatus.Ready then
					return nil
				end
				local ProfileModel = getProfileModel(Text)
				
				return if ProfileModel == nil then nil else {
					combinedName = ProfileModel.names.getCombinedName(p2),
					username = ProfileModel.names.getUsername(p2)
				}
			end),
			status = Computed
		}
		Tbl1[Text] = Data
		
		return Data
	else
		return Entry
	end
end

local function nonEmpty(CombinedName) --[[ Line: 281 | Recovered 2 calls inlined by the compiler ]]
	return if CombinedName == "" then nil else CombinedName
end

return {
	resolveField = function(_, Entry, p1, p2, _)
		-- upvalues: getStatusAndFetch (copy), DataHydrationTypesModule (copy), UserProfileStore (ref), Parent (copy), resolveUserProfileField (copy), getUserProfileStore (copy), getProfileModel (copy)
		if #Entry < 2 then
			return nil, nil
		end
		local Text = tostring(p1)
		local StatusResult = getStatusAndFetch(Text).status(p2)
		
		if StatusResult ~= DataHydrationTypesModule.DataStatus.Ready then
			return nil, StatusResult
		end
		local ProfileModel = getProfileModel(Text)
		
		if ProfileModel then
			return resolveUserProfileField(ProfileModel, Entry[2], p2), StatusResult
		else
			return nil, StatusResult
		end
	end,
	updateFromHydration = function(List)
		-- upvalues: UserProfileStore (ref), Parent (copy), DataCacheModule (copy), getUserProfileStore (copy)
		getUserProfileStore().get().updateFromHydration(List)
		local T = {}
		
		for i, Value in List do
			T[if Value.userId == nil then i else tostring(Value.userId)] = true
		end
		DataCacheModule.replaceItems(T)
	end,
	getAndFetchUserInfo = function(p1)
		-- upvalues: Tbl (copy), SignalsModule (copy), getStatusAndFetch (copy), DataHydrationTypesModule (copy), UserProfileStore (ref), Parent (copy), getUserProfileStore (copy), getProfileModel (copy)
		local Text = tostring(p1)
		local Entry = Tbl[Text]
		
		if Entry == nil then
			local Computed = SignalsModule.createComputed(function(p2)
				-- upvalues: getStatusAndFetch (upval), Text (copy)
				return getStatusAndFetch(Text).status(p2)
			end)
			local Data = {
				info = SignalsModule.createComputed(function(p2)
					-- upvalues: Computed (copy), DataHydrationTypesModule (upval), Text (copy), UserProfileStore (upval), Parent (upval), getUserProfileStore (upval), getProfileModel (upval)
					if Computed(p2) ~= DataHydrationTypesModule.DataStatus.Ready then
						return nil
					end
					local ProfileModel = getProfileModel(Text)
					
					return if ProfileModel == nil then nil else {
						userId = tonumber(Text),
						displayName = ProfileModel.names.getDisplayName(p2),
						username = ProfileModel.names.getUsername(p2),
						hasVerifiedBadge = ProfileModel.getIsVerified ~= nil and ProfileModel.getIsVerified(p2)
					}
				end),
				status = Computed
			}
			Tbl[Text] = Data
			
			return Data
		else
			return Entry
		end
	end,
	getAndFetchUserNames = getAndFetchUserNames,
	getAndFetchUserNamesByUserIds = function(List)
		-- upvalues: getAndFetchUserNames (copy), SignalsModule (copy), DataHydrationTypesModule (copy), nonEmpty (copy)
		local T = {}
		
		for _, Value in List do
			if tonumber(Value) ~= nil then
				T[Value] = getAndFetchUserNames(Value)
			end
		end
		return SignalsModule.createComputed(function(p1)
			-- upvalues: DataHydrationTypesModule (upval), T (copy), nonEmpty (upval)
			local Ready = DataHydrationTypesModule.DataStatus.Ready
			local NamesByUserId = {}
			
			for i, Value in T do
				local StatusResult = Value.status(p1)
				
				if StatusResult == DataHydrationTypesModule.DataStatus.NotReady then
					Ready = DataHydrationTypesModule.DataStatus.NotReady
				elseif StatusResult == DataHydrationTypesModule.DataStatus.Failed and Ready == DataHydrationTypesModule.DataStatus.Ready then
					Ready = DataHydrationTypesModule.DataStatus.Failed
				end
				local NamesResult = Value.names(p1)
				
				if NamesResult then
					local CombinedName = NamesResult.combinedName
					local NonEmptyResult = nonEmpty(CombinedName)
					local Username = NamesResult.username
					NamesByUserId[i] = {
						combinedName = NonEmptyResult,
						username = nonEmpty(Username)
					}
				end
			end
			return { status = Ready, namesByUserId = NamesByUserId }
		end)
	end
}