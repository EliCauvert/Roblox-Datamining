-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.8ms ]]

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local _ = require(ProgressLoading.Parent.DataHydration.ExperienceGuidelines)
local _ = require(script.Parent.RatingDisplayControllerTypes)
local FIntIarcRejoinWindowDaysModule = require(ProgressLoading.Flags.FIntIarcRejoinWindowDays)
local FIntIarcRejoinMaxGamesPerUserModule = require(ProgressLoading.Flags.FIntIarcRejoinMaxGamesPerUser)
local FIntIarcRejoinMaxUsersPerDeviceModule = require(ProgressLoading.Flags.FIntIarcRejoinMaxUsersPerDevice)

local function hasStorageKey()
	-- upvalues: ProgressLoading (copy)
	return require(ProgressLoading.Flags.EngineFeatureIarcRejoinHistoryStorageKey)
end

local function emptyHistory()
	return { v = 1, users = {} }
end

local function readHistory()
	local Success, Result = pcall(function()
		local HttpService = game:GetService("HttpService")
		local IarcRejoinHistoryItem = game:GetService("AppStorageService"):GetItem("IarcRejoinHistory")
		
		if IarcRejoinHistoryItem == nil or IarcRejoinHistoryItem == "" then
			return { v = 1, users = {} }
		else
			return HttpService:JSONDecode(IarcRejoinHistoryItem)
		end
	end)
	
	if not Success or type(Result) ~= "table" or Result.v ~= 1 or type(Result.users) ~= "table" then
		return nil, false
	end
	for i, User in Result.users do
		if type(User) ~= "table" then
			Result.users[i] = nil
			continue
		end
		for i1, Value in User do
			if type(Value) ~= "table" then
				User[i1] = nil
			end
		end
	end
	return Result, true
end

local function writeHistory(p1)
	return (pcall(function()
		-- upvalues: p1 (copy)
		local AppStorageService = game:GetService("AppStorageService")
		AppStorageService:SetItem("IarcRejoinHistory", game:GetService("HttpService"):JSONEncode(p1))
		AppStorageService:Flush()
	end))
end

local function removeOldest(User, Largest, Callback)
	local List = {}
	
	for Key, Value in User do
		table.insert(List, { key = Key, t = Callback(Value) })
	end
	if #List <= Largest then return end
	table.sort(List, function(A, B): boolean
		return A.t < B.t
	end)
	
	for i = 1, #List - Largest do
		User[List[i].key] = nil
	end
end

local function entryTime(p1) --[[ Line: 99 | Recovered 1 call inlined by the compiler ]]
	return if type(p1.t) == "number" then p1.t else 0
end

local function latestTime(List): number
	-- upvalues: entryTime (copy)
	local Largest = 0
	
	for _, Value in List do
		Largest = math.max(Largest, entryTime(Value))
	end
	return Largest
end

local function evictOldest(Input, Str) --[[ Line: 112 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: removeOldest (copy), FIntIarcRejoinMaxGamesPerUserModule (copy), entryTime (copy), FIntIarcRejoinMaxUsersPerDeviceModule (copy), latestTime (copy)
	removeOldest(Input.users[Str], math.max(1, FIntIarcRejoinMaxGamesPerUserModule), entryTime)
	removeOldest(Input.users, math.max(1, FIntIarcRejoinMaxUsersPerDeviceModule), latestTime)
end

local Set = {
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
	
	for _, Value in List do
		table.insert(List1, Callback(Value))
	end
	table.sort(List1)
	
	return "[" .. table.concat(List1, ",") .. "]"
end

local function serializeMap(List): string
	-- upvalues: Set (copy), Callback (ref)
	local List1 = {}
	
	for i, Value in List do
		local Text = tostring(i)
		
		if not Set[Text] then
			table.insert(List1, `{#Text}:{Text}={Callback(Value)}`)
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
		-- upvalues: Callback (ref)
		return string.format(string.rep("%02x", 8), string.byte(game:GetService("EncodingService"):ComputeStringHash(Callback(p1), Enum.HashAlgorithm.Sha256), 1, 8))
	end,
	evaluate = function(p1: number, p2, R, p3, p4)
		-- upvalues: ProgressLoading (copy), readHistory (copy), FIntIarcRejoinWindowDaysModule (copy)
		if p1 <= 0 then
			return { skip = false, reason = "NoUser" }
		end
		if not require(ProgressLoading.Flags.EngineFeatureIarcRejoinHistoryStorageKey) then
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
		local IsNotRMatch = UserEntry.r ~= R
		
		local function show(Reason)
			-- upvalues: Floored (copy), IsNotRMatch (copy)
			return {
				skip = false,
				reason = Reason,
				daysSinceRecorded = Floored,
				ratingChanged = IsNotRMatch
			}
		end
		
		if IsNotRMatch and not p4 then
			return {
				skip = false,
				reason = "FingerprintChanged",
				daysSinceRecorded = Floored,
				ratingChanged = IsNotRMatch
			}
		elseif FIntIarcRejoinWindowDaysModule == 0 then
			return {
				skip = false,
				reason = "WindowDisabled",
				daysSinceRecorded = Floored,
				ratingChanged = IsNotRMatch
			}
		elseif FIntIarcRejoinWindowDaysModule > 0 then
			if type(T) ~= "number" then
				return {
					skip = false,
					reason = "Expired",
					daysSinceRecorded = Floored,
					ratingChanged = IsNotRMatch
				}
			elseif p3 < T then
				return {
					skip = false,
					reason = "ClockSkew",
					daysSinceRecorded = Floored,
					ratingChanged = IsNotRMatch
				}
			elseif FIntIarcRejoinWindowDaysModule * 86400 < p3 - T then
				return {
					skip = false,
					reason = "Expired",
					daysSinceRecorded = Floored,
					ratingChanged = IsNotRMatch
				}
			end
		end
		return {
			skip = true,
			reason = "Skipped",
			daysSinceRecorded = Floored,
			ratingChanged = IsNotRMatch
		}
	end,
	record = function(p1: number, p2, p3, p4)
		-- upvalues: ProgressLoading (copy), readHistory (copy), removeOldest (copy), FIntIarcRejoinMaxGamesPerUserModule (copy), entryTime (copy), FIntIarcRejoinMaxUsersPerDeviceModule (copy), latestTime (copy), evictOldest (copy)
		if p1 <= 0 or not require(ProgressLoading.Flags.EngineFeatureIarcRejoinHistoryStorageKey) then
			return false
		else
			local History = readHistory() or { v = 1, users = {} }
			local Text = tostring(p1)
			local User = History.users[Text] or {}
			History.users[Text] = User
			User[tostring(p2)] = { r = p3, t = p4 }
			evictOldest(History, Text)
			
			return (pcall(function()
				-- upvalues: History (copy)
				local AppStorageService = game:GetService("AppStorageService")
				AppStorageService:SetItem("IarcRejoinHistory", game:GetService("HttpService"):JSONEncode(History))
				AppStorageService:Flush()
			end))
		end
	end
}