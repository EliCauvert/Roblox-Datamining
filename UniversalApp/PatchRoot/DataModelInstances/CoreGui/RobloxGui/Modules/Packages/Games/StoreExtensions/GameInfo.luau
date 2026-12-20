local Games = script:FindFirstAncestor("Games")
local Parent = Games.Parent
local PromiseModule = require(Parent.Promise)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local GameInfoMappingModule = require(Games.Generated.DataStores.GameInfoMapping)

local function _(p1)
	if p1.name then
		p1.name = string.gsub(string.gsub(p1.name, "^[%s]+", ""), "[%s]+$", "")
	end
	return p1
end

local function logError(p1)
	-- upvalues: Parent (copy)
	local DiscoveryEventErrorAnalyticsModule = require(Parent.DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics)
	
	if type(p1) ~= "table" then
		DiscoveryEventErrorAnalyticsModule.reportError("FetchGameDetailsError", (tostring(p1)))
	elseif p1.errorType and p1.errorMessage then
		DiscoveryEventErrorAnalyticsModule.reportError(p1.errorType, p1.errorMessage, p1.customFields)
		
		return
	end
end

local function toGameInfos(p1, p2, UniverseIds, InExperienceDetailsEnabled)
	-- upvalues: GameInfoMappingModule (copy)
	local Records = {}
	
	for _, entry in p1.data do
		if entry then
			local Record = GameInfoMappingModule.toRecord(entry)
			Record.isUnavailable = false
			Records[tostring(entry.id)] = Record
		end
	end
	if InExperienceDetailsEnabled then
		for _, universeId in UniverseIds do
			local Text = tostring(universeId)
			
			if not Records[Text] then
				local v1 = p2[Text]
				local DataResult = if v1 == nil then nil else v1.data(false)
				local T = if DataResult == nil then {} else table.clone(DataResult)
				T.isUnavailable = true
				Records[Text] = T
			end
		end
	end
	return Records
end

local function toCreator(p3)
	local Creator = p3.creator
	
	if Creator == nil or Creator.id == nil then
		return nil
	else
		local Text = tostring(Creator.id)
		
		return {
			creatorId = Text,
			creatorName = Creator.name,
			creatorType = Creator.type,
			isVerified = Creator.hasVerifiedBadge,
			creator_id = Text,
			creator_name = Creator.name,
			creator_type = Creator.type,
			is_verified = Creator.hasVerifiedBadge
		}
	end
end

local function timeToLive()
	-- upvalues: HostFlagsModule (copy)
	return if HostFlagsModule().inExperienceDetailsEnabled then HostFlagsModule().FIntLuaAppThrottleRefreshPlayabilityIntervalSeconds else nil
end

return {
	create = function(_)
		-- upvalues: Games (copy), HostFlagsModule (copy), PromiseModule (copy), toGameInfos (copy), toCreator (copy), logError (copy), Parent (copy), timeToLive (copy)
		local self = setmetatable({}, { __mode = "k" })
		local t = {}
		
		local function _(p3, p4)
			-- upvalues: t (copy)
			if p4 and p4.rootPlaceId then
				t[tostring(p4.rootPlaceId)] = p3
			end
		end
		
		return {
			fetchData = function(List)
				-- upvalues: Games (upval), HostFlagsModule (upval), PromiseModule (upval), toGameInfos (upval), toCreator (upval), self (copy), t (copy)
				local GamesRequestsModule = require(Games.Generated.GamesRequests)
				local UniverseIds = {}
				
				for i in List do
					table.insert(UniverseIds, i)
				end
				local GameDetails, GameDetails2 = GamesRequestsModule.GetGameDetails({ universeIds = table.concat(UniverseIds, ",") }, function(p3)
					return p3
				end)
				
				return GameDetails:andThen(function(Result)
					-- upvalues: HostFlagsModule (upval), GameDetails2 (copy), UniverseIds (copy), PromiseModule (upval), GamesRequestsModule (copy), toGameInfos (upval), List (copy), toCreator (upval), self (upval), t (upval)
					local InExperienceDetailsEnabled = HostFlagsModule().inExperienceDetailsEnabled
					local Response = GameDetails2.state(false).response
					local StatusCode = if Response then Response.statusCode else nil
					
					if InExperienceDetailsEnabled then
						if not Result then
							return PromiseModule.reject({
								errorType = "FetchGameDetailsResponseError",
								errorMessage = "Missing response body",
								responseCode = StatusCode,
								customFields = { universeIds = UniverseIds }
							})
						end
					elseif not Result or not Result.data then
						return PromiseModule.reject("Response Code: nil")
					end
					if InExperienceDetailsEnabled then
						local CheckGetGameDetailsResult, CheckGetGameDetailsResult2 = GamesRequestsModule.checkGetGameDetails(Result)
						
						if not CheckGetGameDetailsResult then
							return PromiseModule.reject({
								errorType = "FetchGameDetailsResponseInvalidInterface",
								responseCode = StatusCode,
								errorMessage = CheckGetGameDetailsResult2,
								customFields = { universeIds = UniverseIds }
							})
						end
					end
					local GameInfos = toGameInfos(Result, List, UniverseIds, InExperienceDetailsEnabled)
					
					for i, entry in Result.data do
						local Creator = if entry then toCreator(entry) else nil
						local GameInfo = if entry then GameInfos[tostring(entry.id)] else nil
						
						if Creator ~= nil and GameInfo ~= nil then
							self[GameInfo] = Creator
						end
					end
					for i, gameInfo in GameInfos do
						if gameInfo and gameInfo.rootPlaceId then
							t[tostring(gameInfo.rootPlaceId)] = i
						end
					end
					return PromiseModule.resolve(GameInfos)
				end)
			end,
			logError = if HostFlagsModule().inExperienceDetailsEnabled then logError else nil,
			sanitizeItem = function(Key)
				-- upvalues: self (copy), Parent (upval)
				local SelfEntry = self[Key]
				
				if SelfEntry ~= nil then
					self[Key] = nil
					require(Parent.Creators.Generated.DataStores.CreatorDataStore).get().update(SelfEntry.creatorId, SelfEntry)
				end
				if Key.name then
					Key.name = string.gsub(string.gsub(Key.name, "^[%s]+", ""), "[%s]+$", "")
				end
				return Key
			end,
			timeToLive = timeToLive,
			api = function(p3)
				-- upvalues: t (copy)
				return {
					update = function(p4, p5, p6)
						-- upvalues: t (upval), p3 (copy)
						local Text = tostring(p4)
						
						if p5 and p5.rootPlaceId then
							t[tostring(p5.rootPlaceId)] = Text
						end
						p3.update(p4, p5, p6)
					end,
					updateMany = function(List, p4)
						-- upvalues: t (upval), p3 (copy)
						for i, value in List do
							if value and value.rootPlaceId then
								t[tostring(value.rootPlaceId)] = i
							end
						end
						p3.updateMany(List, p4)
					end,
					fillMany = function(List)
						-- upvalues: p3 (copy), t (upval)
						p3.fillMany(List)
						
						for i in List do
							local GetResult = p3.get(i)
							local DataResult = if GetResult == nil then nil else GetResult.data(false)
							
							if DataResult and DataResult.rootPlaceId then
								t[tostring(DataResult.rootPlaceId)] = i
							end
						end
					end,
					getUniverseIdForPlaceId = function(p5)
						-- upvalues: t (upval)
						return t[tostring(p5)]
					end
				}
			end
		}
	end
}