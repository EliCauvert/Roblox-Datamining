local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local EncodingService = game:GetService("EncodingService")
local HttpService = game:GetService("HttpService")
local _ = require(ProgressLoading.Parent.DataHydration.ExperienceGuidelines)
local EngineFeatureIarcRejoinHistoryStorageKeyModule = require(ProgressLoading.Flags.EngineFeatureIarcRejoinHistoryStorageKey)
local FIntIarcRejoinWindowDaysModule = require(ProgressLoading.Flags.FIntIarcRejoinWindowDays)
local FIntIarcRejoinMaxGamesPerUserModule = require(ProgressLoading.Flags.FIntIarcRejoinMaxGamesPerUser)
local FIntIarcRejoinMaxUsersPerDeviceModule = require(ProgressLoading.Flags.FIntIarcRejoinMaxUsersPerDevice)

local function _()
	return { v = 1, users = {} }
end

local function readHistory()
	-- upvalues: HttpService (copy)
	local Success, Result = pcall(function()
		-- upvalues: HttpService (upval)
		local IarcRejoinHistoryItem = game:GetService("AppStorageService"):GetItem("IarcRejoinHistory")
		
		return if IarcRejoinHistoryItem == nil or IarcRejoinHistoryItem == "" then { v = 1, users = {} } else HttpService:JSONDecode(IarcRejoinHistoryItem)
	end)
	
	if Success and type(Result) == "table" and Result.v == 1 and type(Result.users) == "table" then
		return Result, true
	else
		return nil, false
	end
end

local _ = function(p1)
	-- upvalues: HttpService (copy)
	return (pcall(function()
		-- upvalues: HttpService (upval), p1 (copy)
		local AppStorageService = game:GetService("AppStorageService")
		AppStorageService:SetItem("IarcRejoinHistory", HttpService:JSONEncode(p1))
		AppStorageService:Flush()
	end))
end

local function removeOldest(User, Largest, Callback)
	local List = {}
	
	for Key, value in User do
		table.insert(List, { key = Key, t = Callback(value) })
	end
	if #List <= Largest then return end
	table.sort(List, function(A, B): boolean
		return A.t < B.t
	end)
	
	for i = 1, #List - Largest do
		User[List[i].key] = nil
	end
end

local function entryTime(p1)
	return if type(p1.t) == "number" then p1.t else 0
end

local function latestTime(List): number
	local Largest = 0
	
	for _, value in List do
		Largest = math.max(Largest, if type(value.t) == "number" then value.t else 0)
	end
	return Largest
end

local _ = function(p1, p2)
	-- upvalues: removeOldest (copy), FIntIarcRejoinMaxGamesPerUserModule (copy), entryTime (copy), FIntIarcRejoinMaxUsersPerDeviceModule (copy), latestTime (copy)
	removeOldest(p1.users[p2], math.max(1, FIntIarcRejoinMaxGamesPerUserModule), entryTime)
	removeOldest(p1.users, math.max(1, FIntIarcRejoinMaxUsersPerDeviceModule), latestTime)
end

local config = {
	universeId = true,
	widthPx = true,
	heightPx = true,
	aspectRatio = true,
	contentSource = true
}
local Callback = nil

local function serializeList(List): string
	-- upvalues: Callback (ref)
	local List1 = {}
	
	for _, value in List do
		table.insert(List1, Callback(value))
	end
	table.sort(List1)
	
	return "[" .. table.concat(List1, ",") .. "]"
end

local function serializeMap(List): string
	-- upvalues: config (copy), Callback (ref)
	local List1 = {}
	
	for i, value in List do
		local Text = tostring(i)
		
		if not config[Text] then
			table.insert(List1, `{#Text}:{Text}={Callback(value)}`)
		end
	end
	table.sort(List1)
	
	return "{" .. table.concat(List1, ",") .. "}"
end

Callback = function(p1)
	-- upvalues: serializeList (copy), serializeMap (copy)
	if type(p1) == "table" then
		return if #p1 > 0 then serializeList(p1) else serializeMap(p1)
	else
		local Text = tostring(p1)
		
		return `{type(p1)}{#Text}:{Text}`
	end
end

return {
	STORAGE_KEY = "IarcRejoinHistory",
	fingerprint = function(p1): string
		-- upvalues: EncodingService (copy), Callback (ref)
		return string.format(string.rep("%02x", 8), string.byte(EncodingService:ComputeStringHash(Callback(p1), Enum.HashAlgorithm.Sha256), 1, 8))
	end,
	evaluate = function(p1: number, p2, R, p3)
		-- upvalues: EngineFeatureIarcRejoinHistoryStorageKeyModule (copy), readHistory (copy), FIntIarcRejoinWindowDaysModule (copy)
		if p1 <= 0 then
			return { skip = false, reason = "NoUser" }
		end
		if not EngineFeatureIarcRejoinHistoryStorageKeyModule then
			return { skip = false, reason = "NoStorageKey" }
		end
		local History, History2 = readHistory()
		
		if not History2 or History == nil then
			return { skip = false, reason = "StorageError" }
		end
		local User = History.users[tostring(p1)]
		local UserEntry = User and User[tostring(p2)]
		
		if type(UserEntry) ~= "table" then
			return { skip = false, reason = "NoEntry" }
		end
		local T = UserEntry.t
		local Floored = if type(T) == "number" then math.floor((p3 - T) / 86400) else nil
		
		local function _(Reason)
			-- upvalues: Floored (copy)
			return {
				skip = false,
				reason = Reason,
				daysSinceRecorded = Floored
			}
		end
		
		if UserEntry.r ~= R then
			return {
				skip = false,
				reason = "FingerprintChanged",
				daysSinceRecorded = Floored
			}
		elseif FIntIarcRejoinWindowDaysModule == 0 then
			return {
				skip = false,
				reason = "WindowDisabled",
				daysSinceRecorded = Floored
			}
		elseif FIntIarcRejoinWindowDaysModule > 0 then
			if type(T) ~= "number" then
				return {
					skip = false,
					reason = "Expired",
					daysSinceRecorded = Floored
				}
			elseif p3 < T then
				return {
					skip = false,
					reason = "ClockSkew",
					daysSinceRecorded = Floored
				}
			elseif FIntIarcRejoinWindowDaysModule * 86400 < p3 - T then
				return {
					skip = false,
					reason = "Expired",
					daysSinceRecorded = Floored
				}
			end
		end
		return {
			skip = true,
			reason = "Skipped",
			daysSinceRecorded = Floored
		}
	end,
	record = function(p1: number, p2, p3, p4)
		-- upvalues: EngineFeatureIarcRejoinHistoryStorageKeyModule (copy), readHistory (copy), removeOldest (copy), FIntIarcRejoinMaxGamesPerUserModule (copy), entryTime (copy), FIntIarcRejoinMaxUsersPerDeviceModule (copy), latestTime (copy), HttpService (copy)
		if p1 <= 0 or not EngineFeatureIarcRejoinHistoryStorageKeyModule then
			return false
		else
			local History = readHistory() or { v = 1, users = {} }
			local Text = tostring(p1)
			local User = History.users[Text] or {}
			History.users[Text] = User
			User[tostring(p2)] = { r = p3, t = p4 }
			removeOldest(History.users[Text], math.max(1, FIntIarcRejoinMaxGamesPerUserModule), entryTime)
			removeOldest(History.users, math.max(1, FIntIarcRejoinMaxUsersPerDeviceModule), latestTime)
			
			return (pcall(function()
				-- upvalues: HttpService (upval), History (copy)
				local AppStorageService = game:GetService("AppStorageService")
				AppStorageService:SetItem("IarcRejoinHistory", HttpService:JSONEncode(History))
				AppStorageService:Flush()
			end))
		end
	end
}