local Games = script:FindFirstAncestor("Games")
local Parent = Games.Parent
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local GamesRequestsModule = require(Games.Generated.GamesRequests)
local CreateEntityStoreModule = require(Parent.Data.createEntityStore)

local function _(p1, p2)
	return if type(p1) == "table" then p1[p2] else nil
end

local _ = function(p1)
	return if type(p1) == "boolean" then p1 else nil
end

local _ = function(p1)
	return if type(p1) == "string" then p1 else nil
end

local _ = function(p1)
	return if type(p1) == "table" then p1 else nil
end

local function copyObject2(PlayableUxTreatment)
	if type(PlayableUxTreatment) ~= "table" then
		return nil
	end
	local Treatment = PlayableUxTreatment.treatment
	local Treatment1 = if type(Treatment) == "string" then Treatment else nil
	
	if Treatment1 == nil then
		return nil
	else
		local Data = PlayableUxTreatment.data
		local Data1 = if type(Data) == "table" then Data else nil
		
		return if PlayableUxTreatment.data == nil or Data1 ~= nil then { treatment = Treatment1, data = Data1 } else nil
	end
end

local function copyObject4(Record)
	if type(Record) ~= "table" then
		return nil
	end
	local IsPlayable = Record.isPlayable
	local IsPlayable1 = if type(IsPlayable) == "boolean" then IsPlayable else nil
	
	if IsPlayable1 == nil then
		return nil
	else
		local PlayabilityStatus = Record.playabilityStatus
		local PlayabilityStatus1 = if type(PlayabilityStatus) == "string" then PlayabilityStatus else nil
		
		return if Record.playabilityStatus == nil or PlayabilityStatus1 ~= nil then {
			isPlayable = IsPlayable1,
			playabilityStatus = PlayabilityStatus1
		} else nil
	end
end

local function toRecord(Record)
	-- upvalues: copyObject2 (copy), copyObject4 (copy)
	local IsPlayable = if type(Record) == "table" then Record.isPlayable else nil
	local IsPlayable1 = if type(IsPlayable) == "boolean" then IsPlayable else nil
	local PlayabilityStatus = if type(Record) == "table" then Record.playabilityStatus else nil
	local PlayabilityStatus1 = if type(PlayabilityStatus) == "string" then PlayabilityStatus else nil
	local DemoModeAvailable = if type(Record) == "table" then Record.demoModeAvailable else nil
	local DemoModeAvailable1 = if type(DemoModeAvailable) == "boolean" then DemoModeAvailable else nil
	local UnplayableDisplayText = if type(Record) == "table" then Record.unplayableDisplayText else nil
	
	return {
		isPlayable = IsPlayable1,
		playabilityStatus = PlayabilityStatus1,
		demoModeAvailable = DemoModeAvailable1,
		playableUxTreatment = copyObject2(if type(Record) == "table" then Record.playableUxTreatment else nil),
		privatePlaytestInfo = copyObject4(if type(Record) == "table" then Record.privatePlaytestInfo else nil),
		unplayableDisplayText = if type(UnplayableDisplayText) == "string" then UnplayableDisplayText else nil
	}
end

local function passBody(p1)
	return p1
end

local function fetchData(List)
	-- upvalues: GamesRequestsModule (copy), passBody (copy), toRecord (copy)
	local List1 = {}
	
	for i in List do
		table.insert(List1, i)
	end
	table.sort(List1)
	
	return (GamesRequestsModule.GetPlayabilityStatus({ universeIds = table.concat(List1, ",") }, passBody):andThen(function(Result)
		-- upvalues: List1 (copy), GamesRequestsModule (upval), toRecord (upval)
		if not Result then
			error({
				errorType = "FetchPlayabilityResponseError",
				errorMessage = "Missing response body",
				customFields = { universeIds = List1 }
			})
		end
		local CheckGetPlayabilityStatusResult, CheckGetPlayabilityStatusResult2 = GamesRequestsModule.checkGetPlayabilityStatus(Result)
		
		if not CheckGetPlayabilityStatusResult then
			error({
				errorType = "FetchPlayabilityResponseInvalidInterface",
				errorMessage = CheckGetPlayabilityStatusResult2 or "",
				customFields = { universeIds = List1 }
			})
		end
		local t = {}
		
		if type(Result) ~= "table" then
			return t
		end
		for _, value in Result do
			if type(value) == "table" then
				local UniverseId = if type(value) == "table" then value.universeId else nil
				
				if type(UniverseId) == "number" then
					t[tostring(UniverseId)] = toRecord(value)
				end
			end
		end
		return t
	end))
end

local function logError(p1)
	-- upvalues: Parent (copy)
	local DiscoveryEventErrorAnalyticsModule = require(Parent.DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics)
	
	if type(p1) == "table" then
		local ErrorType = p1.errorType
		local ErrorMessage = p1.errorMessage
		
		if type(ErrorType) == "string" and type(ErrorMessage) == "string" then
			DiscoveryEventErrorAnalyticsModule.reportError(ErrorType, ErrorMessage, p1.customFields)
			
			return
		end
	else
		DiscoveryEventErrorAnalyticsModule.reportError("FetchPlayabilityError", (tostring(p1)))
	end
end

return require(Parent.Host.hostScoped)("Games.Playability", function(p1)
	-- upvalues: CreateEntityStoreModule (copy), HostFlagsModule (copy), logError (copy), fetchData (copy)
	return CreateEntityStoreModule(p1, {
		name = "Games.Playability",
		cache = {
			fetchedFields = table.freeze({
				"isPlayable", "playabilityStatus", "demoModeAvailable", "playableUxTreatment",
				"privatePlaytestInfo", "unplayableDisplayText"
			}),
			timeToLiveSec = HostFlagsModule().FIntLuaAppThrottleRefreshPlayabilityIntervalSeconds
		},
		resolver = { logError = logError },
		fetchData = fetchData
	})
end)