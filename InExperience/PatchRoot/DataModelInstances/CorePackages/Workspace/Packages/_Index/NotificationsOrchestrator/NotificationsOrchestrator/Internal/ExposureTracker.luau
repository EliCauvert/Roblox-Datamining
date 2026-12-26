-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 9.6ms ]]

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local NotificationsOrchestrator = script:FindFirstAncestor("NotificationsOrchestrator")
local Parent = NotificationsOrchestrator.Parent
local CreateSessionScopedSignalFunction = require(Parent.SignalsUtils).createSessionScopedSignal
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local SafeAppStorageService = require(Parent.AvatarExperienceCommon).Lib.SafeAppStorageService
local FIntNotificationsOrchestratorExposureTrackerVersionModule = require(NotificationsOrchestrator.Flags.FIntNotificationsOrchestratorExposureTrackerVersion)
local _ = require(NotificationsOrchestrator.Types)
local SessionScopedSignal, SessionScopedSignal2 = CreateSessionScopedSignalFunction({})

local function currentUserId() --[[ Line: 60 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: LocalUserIdStore (copy), Players (copy)
	local CurrentUserId = LocalUserIdStore.getCurrentUserId(false)
	
	if CurrentUserId == "" then
		local LocalPlayer = Players.LocalPlayer
		
		return if LocalPlayer == nil or not (LocalPlayer.UserId > 0) then "default_userid" else tostring(LocalPlayer.UserId)
	else
		return CurrentUserId
	end
end

local function systemNow(): number
	return os.time()
end

local Callback = systemNow

local function now()
	-- upvalues: Callback (ref)
	return Callback()
end

local function currentVersionKey(): string --[[ Line: 83 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: FIntNotificationsOrchestratorExposureTrackerVersionModule (copy)
	return (tostring(FIntNotificationsOrchestratorExposureTrackerVersionModule))
end

local function emptyRecord()
	return { count = 0, lastShownAt = 0, shownAt = {} }
end

local function decodeShownAt(ShownAt)
	if typeof(ShownAt) ~= "table" then
		return {}
	end
	local List = {}
	
	for _, Value in ShownAt do
		if typeof(Value) == "number" then
			table.insert(List, Value)
		end
	end
	return List
end

local function decodeRecord(Count)
	-- upvalues: decodeShownAt (copy)
	return if typeof(Count) == "number" then { lastShownAt = 0, count = Count, shownAt = {} } elseif typeof(Count) == "table" then {
		count = if typeof(Count.count) == "number" then Count.count else 0,
		lastShownAt = if typeof(Count.lastShownAt) == "number" then Count.lastShownAt else 0,
		shownAt = decodeShownAt(Count.shownAt)
	} else nil
end

local function decodeRecords(List)
	-- upvalues: decodeRecord (copy)
	local T = {}
	
	for i, Value in List do
		if typeof(i) == "string" then
			local DecodeRecordResult = decodeRecord(Value)
			
			if DecodeRecordResult ~= nil then
				T[i] = DecodeRecordResult
			end
		end
	end
	return T
end

local function readTracker()
	-- upvalues: SafeAppStorageService (copy), HttpService (copy)
	local NotificationsOrchestratorGlobalTrackerItem = SafeAppStorageService.getItem("NotificationsOrchestratorGlobalTracker")
	
	if NotificationsOrchestratorGlobalTrackerItem == "" then
		return {}
	end
	local Success, Result = pcall(function()
		-- upvalues: HttpService (upval), NotificationsOrchestratorGlobalTrackerItem (copy)
		return HttpService:JSONDecode(NotificationsOrchestratorGlobalTrackerItem)
	end)
	
	if not Success or typeof(Result) ~= "table" then
		return {}
	end
	local T = {}
	
	for i, Value in Result do
		if typeof(i) == "string" then
			T[i] = Value
		end
	end
	return T
end

local function writeTracker(Input) --[[ Line: 163 | Recovered 9 calls inlined by the compiler ]]
	-- upvalues: SafeAppStorageService (copy), HttpService (copy)
	SafeAppStorageService.setItem("NotificationsOrchestratorGlobalTracker", HttpService:JSONEncode(Input))
	SafeAppStorageService.flush()
end

local function dropOlderVersions(List): boolean --[[ Line: 170 | Recovered 8 calls inlined by the compiler ]]
	-- upvalues: FIntNotificationsOrchestratorExposureTrackerVersionModule (copy)
	local Flag = false
	
	for i in List do
		local Number: number? = tonumber(i)
		
		if Number ~= nil and Number < FIntNotificationsOrchestratorExposureTrackerVersionModule then
			List[i] = nil
			Flag = true
		end
	end
	return Flag
end

local function loadTracker()
	-- upvalues: readTracker (copy), FIntNotificationsOrchestratorExposureTrackerVersionModule (copy), SafeAppStorageService (copy), HttpService (copy), dropOlderVersions (copy), writeTracker (copy)
	local Tracker = readTracker()
	if dropOlderVersions(Tracker) then
		writeTracker(Tracker)
	end
	return Tracker
end

local function recordsForCurrentUser(p1)
	-- upvalues: FIntNotificationsOrchestratorExposureTrackerVersionModule (copy), LocalUserIdStore (copy), Players (copy), decodeRecords (copy), currentUserId (copy), currentVersionKey (copy)
	local v1 = p1[currentVersionKey()]
	
	if typeof(v1) ~= "table" then
		return {}
	end
	local CurrentUserIdResult: string = currentUserId()
	local v2 = v1[CurrentUserIdResult]
	
	return if typeof(v2) == "table" then decodeRecords(v2) else {}
end

local function readPersistedRecords()
	-- upvalues: recordsForCurrentUser (copy), readTracker (copy), FIntNotificationsOrchestratorExposureTrackerVersionModule (copy), SafeAppStorageService (copy), HttpService (copy), dropOlderVersions (copy), writeTracker (copy)
	local Tracker = readTracker()
	if dropOlderVersions(Tracker) then
		writeTracker(Tracker)
	end
	return (recordsForCurrentUser(Tracker))
end

local function writePersistedRecords(p1)
	-- upvalues: readTracker (copy), FIntNotificationsOrchestratorExposureTrackerVersionModule (copy), SafeAppStorageService (copy), HttpService (copy), LocalUserIdStore (copy), Players (copy), currentUserId (copy), dropOlderVersions (copy), writeTracker (copy), currentVersionKey (copy)
	local Tracker = readTracker()
	if dropOlderVersions(Tracker) then
		writeTracker(Tracker)
	end
	local CurrentVersionKeyResult: string = currentVersionKey()
	local T = {}
	local TrackerEntry = Tracker[CurrentVersionKeyResult]
	
	if typeof(TrackerEntry) == "table" then
		for i, Value in TrackerEntry do
			if typeof(i) == "string" then
				T[i] = Value
			end
		end
	end
	local CurrentUserIdResult: string = currentUserId()
	T[CurrentUserIdResult] = p1
	Tracker[CurrentVersionKeyResult] = T
	writeTracker(Tracker)
end

local function initialize()
	-- upvalues: readTracker (copy), FIntNotificationsOrchestratorExposureTrackerVersionModule (copy), SafeAppStorageService (copy), HttpService (copy), dropOlderVersions (copy), writeTracker (copy)
	local Tracker = readTracker()
	if dropOlderVersions(Tracker) then
		writeTracker(Tracker)
	end
end

local function snapshot(p2) --[[ Line: 228 | Recovered 5 calls inlined by the compiler ]]
	return if p2 == nil then { count = 0, lastShownAt = 0, shownAt = {} } else {
		count = p2.count,
		lastShownAt = p2.lastShownAt,
		shownAt = table.clone(p2.shownAt)
	}
end

local function retainRecent(ShownAt, LastShownAt, Seconds) --[[ Line: 239 | Recovered 2 calls inlined by the compiler ]]
	local LastShownAtDelta = LastShownAt - Seconds
	local List = {}
	
	for _, Value in ShownAt do
		if LastShownAtDelta <= Value then
			table.insert(List, Value)
		end
	end
	return List
end

local function record(Key, p2)
	-- upvalues: Callback (ref), SessionScopedSignal (copy), SessionScopedSignal2 (copy), recordsForCurrentUser (copy), readTracker (copy), FIntNotificationsOrchestratorExposureTrackerVersionModule (copy), SafeAppStorageService (copy), HttpService (copy), writePersistedRecords (copy), dropOlderVersions (copy), retainRecent (copy), writeTracker (copy), snapshot (copy)
	local CallbackResult = Callback()
	
	if p2 == "session" then
		local Copy = table.clone(SessionScopedSignal(false))
		local Entry = Copy[Key]
		Copy[Key] = {
			count = (if Entry == nil then 0 else Entry.count) + 1,
			lastShownAt = CallbackResult,
			shownAt = {}
		}
		SessionScopedSignal2(Copy)
		
		return
	end
	local Tracker = readTracker()
	if dropOlderVersions(Tracker) then
		writeTracker(Tracker)
	end
	local RecordsForCurrentUserResult = recordsForCurrentUser(Tracker)
	local RecordsForCurrentUserResultEntry = RecordsForCurrentUserResult[Key]
	local Config = if RecordsForCurrentUserResultEntry == nil then { count = 0, lastShownAt = 0, shownAt = {} } else snapshot(RecordsForCurrentUserResultEntry)
	Config.count += 1
	Config.lastShownAt = CallbackResult
	
	if typeof(p2) == "table" and p2.kind == "rolling" then
		table.insert(Config.shownAt, CallbackResult)
		Config.shownAt = retainRecent(Config.shownAt, CallbackResult, p2.seconds)
	end
	RecordsForCurrentUserResult[Key] = Config
	writePersistedRecords(RecordsForCurrentUserResult)
end

local function getExposure(p2, p3)
	-- upvalues: SessionScopedSignal (copy), recordsForCurrentUser (copy), readTracker (copy), FIntNotificationsOrchestratorExposureTrackerVersionModule (copy), SafeAppStorageService (copy), HttpService (copy), dropOlderVersions (copy), writeTracker (copy), snapshot (copy)
	if p3 == "session" then
		local SessionScopedSignalResultEntry = SessionScopedSignal(false)[p2]
		
		return snapshot(SessionScopedSignalResultEntry)
	end
	local Tracker = readTracker()
	if dropOlderVersions(Tracker) then
		writeTracker(Tracker)
	end
	local RecordsForCurrentUserResultEntry = recordsForCurrentUser(Tracker)[p2]
	
	return snapshot(RecordsForCurrentUserResultEntry)
end

local function getCount(p2, p3)
	-- upvalues: SessionScopedSignal (copy), recordsForCurrentUser (copy), readTracker (copy), FIntNotificationsOrchestratorExposureTrackerVersionModule (copy), SafeAppStorageService (copy), HttpService (copy), Callback (ref), dropOlderVersions (copy), retainRecent (copy), writeTracker (copy), snapshot (copy)
	local SnapshotResult = nil
	if p3 == "session" then
		local SessionScopedSignalResultEntry = SessionScopedSignal(false)[p2]
		SnapshotResult = snapshot(SessionScopedSignalResultEntry)
	else
		local Tracker = readTracker()
		if dropOlderVersions(Tracker) then
			writeTracker(Tracker)
		end
		local RecordsForCurrentUserResultEntry = recordsForCurrentUser(Tracker)[p2]
		SnapshotResult = snapshot(RecordsForCurrentUserResultEntry)
	end
	if typeof(p3) ~= "table" or p3.kind ~= "rolling" then
		return SnapshotResult.count
	end
	local ShownAt = SnapshotResult.shownAt
	return #retainRecent(ShownAt, Callback(), p3.seconds)
end

local function setNowForTesting(p2)
	-- upvalues: Callback (ref), systemNow (copy)
	Callback = p2 or systemNow
end

local function resetForTesting()
	-- upvalues: SessionScopedSignal2 (copy), Callback (ref), systemNow (copy)
	SessionScopedSignal2({})
	Callback = systemNow
end

local Tracker = readTracker()
if dropOlderVersions(Tracker) then
	writeTracker(Tracker)
end
return {
	STORAGE_KEY = "NotificationsOrchestratorGlobalTracker",
	record = record,
	getExposure = getExposure,
	getCount = getCount,
	now = now,
	initialize = initialize,
	setNowForTesting = setNowForTesting,
	resetForTesting = resetForTesting
}