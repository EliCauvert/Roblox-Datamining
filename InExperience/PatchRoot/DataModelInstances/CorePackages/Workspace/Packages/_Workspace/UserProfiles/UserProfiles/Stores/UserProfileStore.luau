-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 11.0ms ]]

local UserProfiles = script:FindFirstAncestor("UserProfiles")
local Parent = UserProfiles.Parent
local LumberyakModule = require(Parent.Lumberyak)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagUserProfilePlatformProfile = SharedFlagsModule.FFlagUserProfilePlatformProfile
local PlatformProfileRequestModule = require(Parent.GraphQLServer.PlatformProfileRequest)
local SignalsModule = require(Parent.Signals)
local CreateSignalFunction = SignalsModule.createSignal
local CreateComputedFunction = SignalsModule.createComputed
local UserProfileStoreMaxLoggingLevel = game:DefineFastString("UserProfileStoreMaxLoggingLevel", LumberyakModule.Logger.Levels.Error)
local UserProfileStoreHttpTimeout = game:DefineFastInt("UserProfileStoreHttpTimeout", 1500)
local FIntUserProfileStoreBatchSize = SharedFlagsModule.FIntUserProfileStoreBatchSize
local UserProfileStoreQueueProcessDelay = game:DefineFastInt("UserProfileStoreQueueProcessDelay", 1)
local FFlagEnableVerifiedBadgeStore = SharedFlagsModule.FFlagEnableVerifiedBadgeStore
local FFlagEnableBlackbirdCheck = SharedFlagsModule.FFlagEnableBlackbirdCheck
local UserProfileModelModule = require(script.Parent.UserProfileModel)
local FFlagUserProfileStoreSplitPlatformFieldsModule = require(UserProfiles.Flags.FFlagUserProfileStoreSplitPlatformFields)
local FFlagUserProfileStoreSplitPlatformFieldsModule1 = FFlagUserProfilePlatformProfile and FFlagUserProfileStoreSplitPlatformFieldsModule
local Computed = CreateComputedFunction(function(_)
	-- upvalues: Parent (copy), LumberyakModule (copy), UserProfileStoreMaxLoggingLevel (copy), UserProfileStoreHttpTimeout (copy), FFlagEnableVerifiedBadgeStore (copy), FFlagEnableBlackbirdCheck (copy), UserProfileModelModule (copy), FIntUserProfileStoreBatchSize (copy), FFlagUserProfilePlatformProfile (copy), PlatformProfileRequestModule (copy), FFlagUserProfileStoreSplitPlatformFieldsModule1 (copy), CreateSignalFunction (copy), UserProfileStoreQueueProcessDelay (copy), CreateComputedFunction (copy)
	local UrlBuilderModule = require(Parent.UrlBuilder)
	local UrlBuilder = UrlBuilderModule.UrlBuilder
	local UrlBase = UrlBuilderModule.UrlBase
	local UserProfileStore = LumberyakModule.Logger.new(nil, "UserProfileStore")
	UserProfileStore:setContext({ prefix = "[UserProfileStore] " })
	UserProfileStore:addSink({
		maxLevel = UserProfileStoreMaxLoggingLevel,
		log = function(_, _, _) end
	})
	local HttpService = game:GetService("HttpService")
	local Url = UrlBuilder.new({
		path = "user-profile-api/v1/user/profiles/get-profiles",
		base = UrlBase.APIS
	})()
	local Data = {
		USERNAME = "names.username",
		DISPLAY_NAME = "names.displayName",
		COMBINED_NAME = "names.combinedName",
		IN_EXPERIENCE_COMBINED_NAME = "names.inExperienceCombinedName",
		PLATFORM_NAME = "names.platformName",
		CONTACT_NAME = "names.contactName",
		ALIAS = "names.alias",
		PLATFORM_PROFILE_ID = "platformProfileId",
		IS_VERIFIED = if FFlagEnableVerifiedBadgeStore then "isVerified" else nil,
		HAS_ROBLOX_SUBSCRIPTION = if FFlagEnableBlackbirdCheck then "hasRobloxSubscription" else nil
	}
	local CreateResults = {}
	local T = {}
	local T1 = {}
	local Flag = false
	
	local function getOrCreateByUserId(Key)
		-- upvalues: CreateResults (copy), UserProfileStore (copy), UserProfileModelModule (upval)
		local CreateResult = CreateResults[Key]
		
		if CreateResult == nil then
			UserProfileStore:trace("Creating profile: {}", Key)
			local NewUserProfileModel = UserProfileModelModule.create(Key)
			CreateResults[Key] = NewUserProfileModel
			
			return NewUserProfileModel
		else
			UserProfileStore:trace("Found profile: {}", Key)
			
			return CreateResult
		end
	end
	
	local Tbl = { Data.PLATFORM_NAME, Data.PLATFORM_PROFILE_ID }
	local Copy = table.clone(Tbl)
	table.sort(Copy)
	local Joined = table.concat(Copy, ",")
	
	local function performBatchFetch(p1, Text: string, List, p2)
		-- upvalues: UserProfileStore (copy), T (copy), FIntUserProfileStoreBatchSize (upval), FFlagUserProfilePlatformProfile (upval), PlatformProfileRequestModule (upval), HttpService (copy), Url (copy), UserProfileStoreHttpTimeout (copy), CreateResults (copy), UserProfileModelModule (upval), FFlagUserProfileStoreSplitPlatformFieldsModule1 (upval), Joined (copy), performBatchFetch (copy)
		if #p1 == 0 then
			UserProfileStore:trace("No more ids to fetch. Setting result.")
			
			for _, Value in ipairs(List) do
				local Data = {}
				local Entry = T[Text]
				
				for _, UserId in Value.userIds do
					local Entry1 = Entry[UserId]
					
					if Entry1 then
						UserProfileStore:trace("Found cached profile: {}", UserId)
						table.insert(Data, Entry1)
					else
						UserProfileStore:debug("Expected cached profile: {}", UserId)
					end
				end
				local Data1 = { status = if p2 then "success" else "failed", data = Data }
				Value.setResult(Data1)
				local CallbackFunction: (any) -> () = Value.callback
				
				if CallbackFunction ~= nil then
					CallbackFunction(Data1)
				end
			end
		else
			local UserIds = {}
			local List1 = {}
			
			if FIntUserProfileStoreBatchSize < #p1 then
				UserIds = {}
				
				for i = 1, FIntUserProfileStoreBatchSize do
					table.insert(UserIds, p1[i])
				end
				for i = FIntUserProfileStoreBatchSize + 1, #p1 do
					table.insert(List1, p1[i])
				end
			else
				UserIds = p1
			end
			local Parts = string.split(Text, ",")
			local Json = HttpService:JSONEncode({
				userIds = UserIds,
				fields = Parts,
				includePlatformProfile = if FFlagUserProfilePlatformProfile and PlatformProfileRequestModule.hasPlatformFields(Parts) then true else nil
			})
			UserProfileStore:debug("Fetching: {}", Json)
			HttpService:RequestInternal({
				Method = "POST",
				Priority = 0,
				Url = Url,
				Body = Json,
				Timeout = UserProfileStoreHttpTimeout,
				CachePolicy = Enum.HttpCachePolicy.None,
				Headers = {
					["Content-Type"] = "application/json",
					Accept = "application/json"
				},
				RequestType = Enum.HttpRequestType.Default
			}):Start(function(Enabled, p3)
				-- upvalues: HttpService (upval), UserProfileStore (upval), Json (copy), FFlagUserProfilePlatformProfile (upval), PlatformProfileRequestModule (upval), Parts (copy), T (upval), Text (copy), CreateResults (upval), UserProfileModelModule (upval), FFlagUserProfileStoreSplitPlatformFieldsModule1 (upval), Joined (upval), UserIds (ref), performBatchFetch (upval), List1 (copy), List (copy), p2 (copy)
				if Enabled == true then
					local Body = p3.Body
					
					if Body ~= nil then
						local _, Result = pcall(function()
							-- upvalues: HttpService (upval), Body (copy)
							return HttpService:JSONDecode(Body)
						end)
						
						if Result ~= nil then
							UserProfileStore:trace("Fetched: {}\nresponse: {}", Json, Body)
							local ProfileDetails = Result.profileDetails
							
							if ProfileDetails ~= nil then
								if FFlagUserProfilePlatformProfile then
									ProfileDetails = PlatformProfileRequestModule.normalizeProfiles(ProfileDetails, Parts)
								end
								local Entry = T[Text]
								
								for _, ProfileDetail in ipairs(ProfileDetails) do
									local Text1 = tostring(ProfileDetail.userId)
									local CreateResult = CreateResults[Text1]
									
									if CreateResult == nil then
										UserProfileStore:trace("Creating profile: {}", Text1)
										CreateResult = UserProfileModelModule.create(Text1)
										CreateResults[Text1] = CreateResult
									else
										UserProfileStore:trace("Found profile: {}", Text1)
									end
									if ProfileDetail then
										UserProfileStore:trace("Updating profile: {}", Text1)
										UserProfileModelModule.update(CreateResult, ProfileDetail)
									end
									Entry[Text1] = CreateResult
								end
								if FFlagUserProfileStoreSplitPlatformFieldsModule1 and Text == Joined then
									for _, UserId in UserIds do
										if Entry[UserId] == nil then
											local CreateResult = CreateResults[UserId]
											
											if CreateResult == nil then
												UserProfileStore:trace("Creating profile: {}", UserId)
												CreateResult = UserProfileModelModule.create(UserId)
												CreateResults[UserId] = CreateResult
											else
												UserProfileStore:trace("Found profile: {}", UserId)
											end
											UserProfileModelModule.update(CreateResult, PlatformProfileRequestModule.normalizeProfiles({ { userId = UserId } }, Parts)[1])
											Entry[UserId] = CreateResult
										end
									end
								end
							end
						end
					end
				else
					UserProfileStore:error("Error fetching")
				end
				performBatchFetch(List1, Text, List, Enabled ~= false and p2)
			end)
		end
	end
	
	local function processQueuedRequests()
		-- upvalues: T1 (ref), UserProfileStore (copy), T (copy), performBatchFetch (copy)
		for i, Value in pairs(T1) do
			UserProfileStore:trace("Processing requests ({}) for fields: {}", #Value, i)
			local T2 = {}
			local List = {}
			local Entry = T[i]
			
			for _, Value1 in ipairs(Value) do
				for _, UserId in ipairs(Value1.userIds) do
					if T2[UserId] == nil then
						T2[UserId] = UserId
						
						if Entry[UserId] == nil then
							table.insert(List, UserId)
						end
					end
				end
			end
			performBatchFetch(List, i, table.clone(Value), true)
		end
		T1 = {}
	end
	
	local function fetchByUserIds(UserIds, List, Callback: (any) -> ())
		-- upvalues: T (copy), CreateResults (copy), UserProfileStore (copy), UserProfileModelModule (upval), CreateSignalFunction (upval), T1 (ref), Flag (ref), FFlagEnableBlackbirdCheck (upval), processQueuedRequests (copy), UserProfileStoreQueueProcessDelay (upval)
		table.sort(List)
		local Joined = table.concat(List, ",")
		local Entry = T[Joined]
		
		if Entry == nil then
			Entry = {}
			T[Joined] = Entry
		end
		local Data = {}
		local Enabled = false
		
		for _, UserId in UserIds do
			local Entry1 = Entry[UserId]
			
			if Entry1 == nil and Enabled == false then
				Enabled = true
			end
			local CreateResult = Entry1
			
			if not CreateResult then
				CreateResult = CreateResults[UserId]
				
				if CreateResult == nil then
					UserProfileStore:trace("Creating profile: {}", UserId)
					CreateResult = UserProfileModelModule.create(UserId)
					CreateResults[UserId] = CreateResult
				else
					UserProfileStore:trace("Found profile: {}", UserId)
				end
			end
			table.insert(Data, CreateResult)
		end
		if Enabled == false then
			UserProfileStore:trace("All requested profiles are cached. Calling back early")
			local Data1 = { status = "success", data = Data }
			local Signal = CreateSignalFunction(Data1)
			
			if Callback ~= nil then
				Callback(Data1)
			end
			return Signal
		else
			local Data2 = { status = "fetching", data = Data }
			local Signal1, Signal2 = CreateSignalFunction(Data2)
			local Entry2 = T1[Joined]
			
			if Entry2 == nil then
				Entry2 = {}
				T1[Joined] = Entry2
			end
			table.insert(Entry2, {
				userIds = UserIds,
				getResult = Signal1,
				setResult = Signal2,
				callback = Callback
			})
			
			if not Flag then
				Flag = true
				
				if FFlagEnableBlackbirdCheck then
					task.defer(function()
						-- upvalues: processQueuedRequests (upval), Flag (upval)
						processQueuedRequests()
						Flag = false
					end)
				else
					task.delay(UserProfileStoreQueueProcessDelay, function()
						-- upvalues: processQueuedRequests (upval), Flag (upval)
						processQueuedRequests()
						Flag = false
					end)
				end
			end
			if Callback ~= nil then
				Callback(Data2)
			end
			return Signal1
		end
	end
	
	local function getNameFields(p3)
		-- upvalues: Data (copy), FFlagUserProfilePlatformProfile (upval), FFlagUserProfileStoreSplitPlatformFieldsModule1 (upval), FFlagEnableVerifiedBadgeStore (upval), FFlagEnableBlackbirdCheck (upval)
		local List = {
			Data.COMBINED_NAME, Data.DISPLAY_NAME, Data.USERNAME,
			Data.IN_EXPERIENCE_COMBINED_NAME, Data.CONTACT_NAME, Data.ALIAS
		}
		
		if not FFlagUserProfilePlatformProfile or p3 and not FFlagUserProfileStoreSplitPlatformFieldsModule1 then
			table.insert(List, Data.PLATFORM_NAME)
			table.insert(List, Data.PLATFORM_PROFILE_ID)
		end
		if FFlagEnableVerifiedBadgeStore then
			table.insert(List, Data.IS_VERIFIED)
		end
		if FFlagEnableBlackbirdCheck then
			table.insert(List, Data.HAS_ROBLOX_SUBSCRIPTION)
		end
		return List
	end
	
	local function getPlatformFields()
		-- upvalues: Tbl (copy)
		return table.clone(Tbl)
	end
	
	local function combineFetchResults(p3, p4)
		return {
			status = if p3.status == "fetching" or p4.status == "fetching" then "fetching" elseif p3.status == "failed" or p4.status == "failed" then "failed" else "success",
			data = p3.data
		}
	end
	
	local function fetchNamesAndPlatformFieldsByUserIds(UserIds, Callback)
		-- upvalues: fetchByUserIds (copy), getNameFields (copy), Tbl (copy), CreateComputedFunction (upval)
		local v1 = nil
		local v2 = nil
		local Status = nil
		
		local function report()
			-- upvalues: Callback (copy), v1 (ref), v2 (ref), Status (ref)
			if Callback == nil or v1 == nil or v2 == nil then return end
			local v3 = v1
			local v4 = v2
			local Data = {
				status = if v3.status == "fetching" or v4.status == "fetching" then "fetching" elseif v3.status == "failed" or v4.status == "failed" then "failed" else "success",
				data = v3.data
			}
			
			if Data.status ~= Status then
				Status = Data.status
				Callback(Data)
			end
		end
		
		local ByUserIds = fetchByUserIds(UserIds, getNameFields(false), function(p3)
			-- upvalues: v1 (ref), Callback (copy), v2 (ref), Status (ref)
			v1 = p3
			
			if Callback ~= nil and v1 ~= nil then
				if v2 == nil then return end
				local v3 = v1
				local v4 = v2
				local Data = {
					status = if v3.status == "fetching" or v4.status == "fetching" then "fetching" elseif v3.status == "failed" or v4.status == "failed" then "failed" else "success",
					data = v3.data
				}
				
				if Data.status ~= Status then
					Status = Data.status
					Callback(Data)
				end
			end
		end)
		local ByUserIds1 = fetchByUserIds(UserIds, table.clone(Tbl), function(p3)
			-- upvalues: v2 (ref), Callback (copy), v1 (ref), Status (ref)
			v2 = p3
			
			if Callback ~= nil and v1 ~= nil then
				if v2 == nil then return end
				local v3 = v1
				local v4 = v2
				local Data = {
					status = if v3.status == "fetching" or v4.status == "fetching" then "fetching" elseif v3.status == "failed" or v4.status == "failed" then "failed" else "success",
					data = v3.data
				}
				
				if Data.status ~= Status then
					Status = Data.status
					Callback(Data)
				end
			end
		end)
		
		return CreateComputedFunction(function(p3)
			-- upvalues: ByUserIds (copy), ByUserIds1 (copy)
			local ByUserIdsResult = ByUserIds(p3)
			local ByUserIdsResult1 = ByUserIds1(p3)
			
			return {
				status = if ByUserIdsResult.status == "fetching" or ByUserIdsResult1.status == "fetching" then "fetching" elseif ByUserIdsResult.status == "failed" or ByUserIdsResult1.status == "failed" then "failed" else "success",
				data = ByUserIdsResult.data
			}
		end)
	end
	
	local function invalidateCachedProfiles(List, List1)
		-- upvalues: T (copy)
		table.sort(List)
		local Entry = T[table.concat(List, ",")]
		
		if Entry == nil then return end
		if List1 == nil then return end
		for _, Value in List1 do
			Entry[Value] = nil
		end
	end
	
	return {
		fetchNamesByUserIds = function(UserIds, Callback, p3)
			-- upvalues: FFlagUserProfileStoreSplitPlatformFieldsModule1 (upval), fetchNamesAndPlatformFieldsByUserIds (copy), fetchByUserIds (copy), getNameFields (copy)
			if FFlagUserProfileStoreSplitPlatformFieldsModule1 and p3 then
				return fetchNamesAndPlatformFieldsByUserIds(UserIds, Callback)
			else
				return (fetchByUserIds(UserIds, getNameFields(p3), Callback))
			end
		end,
		updateFromHydration = function(List)
			-- upvalues: CreateResults (copy), UserProfileStore (copy), UserProfileModelModule (upval)
			for i, Value in List do
				local Text = if Value.userId == nil then i else tostring(Value.userId)
				local CreateResult = CreateResults[Text]
				
				if CreateResult == nil then
					UserProfileStore:trace("Creating profile: {}", Text)
					CreateResult = UserProfileModelModule.create(Text)
					CreateResults[Text] = CreateResult
				else
					UserProfileStore:trace("Found profile: {}", Text)
				end
				UserProfileModelModule.update(CreateResult, {
					names = {
						username = Value.username,
						displayName = Value.displayName
					},
					isVerified = Value.isVerified
				})
			end
		end,
		getProfileByUserId = function(p3)
			-- upvalues: CreateResults (copy)
			return CreateResults[p3]
		end,
		invalidateCachedNamesForUserIds = function(p3)
			-- upvalues: FFlagUserProfileStoreSplitPlatformFieldsModule1 (upval), invalidateCachedProfiles (copy), getNameFields (copy), Tbl (copy), FFlagUserProfilePlatformProfile (upval), Data (copy)
			if FFlagUserProfileStoreSplitPlatformFieldsModule1 then
				invalidateCachedProfiles(getNameFields(false), p3)
				invalidateCachedProfiles(table.clone(Tbl), p3)
				
				return
			end
			if FFlagUserProfilePlatformProfile then
				invalidateCachedProfiles(getNameFields(false), p3)
				invalidateCachedProfiles(getNameFields(true), p3)
			else
				invalidateCachedProfiles({
					Data.COMBINED_NAME, Data.DISPLAY_NAME, Data.USERNAME,
					Data.IN_EXPERIENCE_COMBINED_NAME, Data.CONTACT_NAME, Data.ALIAS,
					Data.PLATFORM_NAME, Data.PLATFORM_PROFILE_ID
				}, p3)
			end
		end
	}
end)

return {
	get = function()
		-- upvalues: Computed (copy)
		return Computed(false)
	end
}