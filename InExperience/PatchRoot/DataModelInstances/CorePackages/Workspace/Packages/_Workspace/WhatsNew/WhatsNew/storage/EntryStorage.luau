-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local WhatsNew = script:FindFirstAncestor("WhatsNew")
local AppCommonLibModule = require(WhatsNew.Parent.AppCommonLib)
local _ = require(WhatsNew.Types)
local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local NewResult = AppCommonLibModule.Utils.AppStorageJsonCacheUtils.new(AppStorageService)

local function getOrCreateStoredEntry(p1, Key)
	local v1 = p1[Key]
	
	if type(v1) ~= "table" then
		v1 = {}
		p1[Key] = v1
	end
	return v1
end

local function emptyDeviceData()
	return { entries = {} }
end

local function normalizeDeviceData(p1) --[[ Line: 49 | Recovered 4 calls inlined by the compiler ]]
	if type(p1.entries) ~= "table" then
		p1.entries = {}
	end
	return p1
end

local function deepClone(Entries)
	-- upvalues: deepClone (copy)
	local T = {}
	
	if type(Entries) == "table" then
		for i, Entry in Entries do
			if type(Entry) == "table" then
				T[i] = deepClone(Entry)
			else
				T[i] = Entry
			end
		end
	end
	return T
end

local function readDeviceData() --[[ Line: 70 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: NewResult (copy)
	local WhatsNewEntriesCachedJsonForKey = NewResult:getCachedJsonForKey("WhatsNewEntries")
	
	return if type(WhatsNewEntriesCachedJsonForKey) == "table" then WhatsNewEntriesCachedJsonForKey else nil
end

local function cloneStoredDeviceData(p1)
	-- upvalues: deepClone (copy), normalizeDeviceData (copy)
	local Data = { entries = deepClone(p1.entries) }
	return normalizeDeviceData(Data)
end

local function writeDeviceData(Input): boolean
	-- upvalues: HttpService (copy), AppStorageService (copy), NewResult (copy)
	local Success, Result = pcall(function()
		-- upvalues: HttpService (upval), Input (copy)
		return HttpService:JSONEncode(Input)
	end)
	
	if not Success or type(Result) ~= "string" then
		warn(`WhatsNew EntryStorage: failed to encode storage: {Result}`)
		
		return false
	end
	local Success1, Result1 = pcall(function()
		-- upvalues: AppStorageService (upval), Result (copy)
		AppStorageService:SetItem("WhatsNewEntries", Result)
		AppStorageService:Flush()
	end)
	
	if Success1 then
		NewResult:getCachedJsonForKey("WhatsNewEntries", true)
		
		return true
	else
		warn(`WhatsNew EntryStorage: failed to persist storage: {Result1}`)
		
		return false
	end
end

local function getDeviceData()
	-- upvalues: NewResult (copy), deepClone (copy), normalizeDeviceData (copy), readDeviceData (copy)
	local DeviceData = readDeviceData()
	
	if DeviceData == nil then
		return { entries = {} }
	end
	local Data = { entries = deepClone(DeviceData.entries) }
	return normalizeDeviceData(Data)
end

local function updateDeviceData(Callback)
	-- upvalues: NewResult (copy), deepClone (copy), writeDeviceData (copy), normalizeDeviceData (copy), readDeviceData (copy)
	local DeviceData = readDeviceData()
	local Data = nil
	
	if DeviceData then
		Data = { entries = deepClone(DeviceData.entries) }
		
		if type(Data.entries) ~= "table" then
			Data.entries = {}
		end
	else
		Data = { entries = {} }
	end
	local CallbackResult = Callback(normalizeDeviceData(Data))
	
	if CallbackResult == nil then return end
	writeDeviceData(normalizeDeviceData(CallbackResult))
end

local function toSnapshot(Entries)
	local T = {}
	
	if type(Entries) ~= "table" then
		return T
	end
	for i, Entry in Entries do
		if type(Entry) == "table" then
			T[i] = { optOutCount = 0, adopted = false, seen = Entry.seen }
		end
	end
	return T
end

return {
	STORAGE_KEY = "WhatsNewEntries",
	clearJsonCacheForTests = function()
		-- upvalues: NewResult (copy)
		NewResult._jsonDecodeCache = {}
	end,
	clearForTests = function()
		-- upvalues: writeDeviceData (copy), NewResult (copy)
		writeDeviceData({ entries = {} })
		NewResult._jsonDecodeCache = {}
	end,
	getEntries = function()
		-- upvalues: NewResult (copy), deepClone (copy), toSnapshot (copy), readDeviceData (copy)
		local DeviceData = readDeviceData()
		local Config = nil
		
		if DeviceData == nil then
			Config = { entries = {} }
		else
			Config = { entries = deepClone(DeviceData.entries) }
			
			if type(Config.entries) ~= "table" then
				Config.entries = {}
			end
		end
		return (toSnapshot(Config.entries))
	end,
	markSeen = function(p1, Seen)
		-- upvalues: updateDeviceData (copy)
		updateDeviceData(function(p2)
			-- upvalues: p1 (copy), Seen (copy)
			local Entries = p2.entries
			local Entry = Entries[p1]
			
			if type(Entry) ~= "table" then
				Entry = {}
				Entries[p1] = Entry
			end
			Entry.seen = Seen
			
			return p2
		end)
	end
}