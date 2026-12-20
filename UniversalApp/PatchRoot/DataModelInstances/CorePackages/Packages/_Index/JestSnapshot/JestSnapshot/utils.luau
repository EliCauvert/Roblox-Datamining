local Parent = script.Parent
local Parent1 = Parent.Parent
local RobloxSharedModule = require(Parent1.RobloxShared)
local FileSystemServiceDataModelService = RobloxSharedModule.getDataModelService("FileSystemService")
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local ErrorFunction = LuauPolyfillModule.Error
local Object = LuauPolyfillModule.Object
local String1 = LuauPolyfillModule.String
local PrettyFormatModule = require(Parent1.PrettyFormat)
local _ = require(Parent.PrettyFormat)
local FormatFunction = PrettyFormatModule.format
local GetSerializersFunction = require(Parent.plugins).getSerializers
local _ = require(Parent.types)
local Callback = nil
local Callback1 = nil

local function _(): string
	return "-- Jest Roblox Snapshot v1, http://roblox.github.io/jest-roblox/snapshot-testing"
end

local _ = function(p1): boolean
	-- upvalues: Array (copy)
	return p1 and (typeof(p1) == "table" and not Array.isArray(p1))
end

local function serialize(p1, p2, p3)
	-- upvalues: Callback (ref), FormatFunction (copy), Object (copy), GetSerializersFunction (copy)
	return Callback(FormatFunction(p1, Object.assign({
		escapeRegex = true,
		printFunctionName = false,
		indent = p2 or 2,
		plugins = GetSerializersFunction()
	}, p3 or {})))
end

local _ = function(Text): string
	return "[=[\n" .. Text .. "]=]"
end

local EnsureDirectoryExistsFunction = RobloxSharedModule.ensureDirectoryExists

Callback = function(Text: string): string
	return (string.gsub(string.gsub(Text, "\r\n", "\n"), "\r", "\n"))
end

local _ = function(List)
	local function padnum(Text: string): string
		return ("%03d%s"):format(string.len(Text), Text)
	end
	
	table.sort(List, function(A, B): boolean
		-- upvalues: padnum (copy)
		return tostring(A):gsub("%d+", padnum) < tostring(B):gsub("%d+", padnum)
	end)
	
	return List
end

local function deepMergeArray(p1, List)
	-- upvalues: Array (copy), deepMergeArray (copy), Callback1 (ref)
	local FromResult = Array.from(p1)
	
	for i, value in ipairs(List) do
		local FromResultEntry = FromResult[i]
		
		if Array.isArray(p1[i]) then
			FromResult[i] = deepMergeArray(p1[i], value)
		elseif FromResultEntry and (typeof(FromResultEntry) == "table" and not Array.isArray(FromResultEntry)) then
			FromResult[i] = Callback1(p1[i], value)
		else
			FromResult[i] = value
		end
	end
	return FromResult
end

Callback1 = function(Tbl, List)
	-- upvalues: Array (copy), Object (copy), Callback1 (ref), deepMergeArray (copy)
	if not Tbl or (typeof(Tbl) ~= "table" or Array.isArray(Tbl)) or (not List or (typeof(List) ~= "table" or Array.isArray(List))) then
		return if Array.isArray(Tbl) and Array.isArray(List) then deepMergeArray(Tbl, List) else Tbl
	end
	local Copy = table.clone(Tbl)
	
	for i, _ in pairs(List) do
		local Entry = List[i]
		
		if Entry and (typeof(Entry) == "table" and not Array.isArray(Entry)) and not List[i]["$$typeof"] then
			if Tbl[i] then
				Copy[i] = Callback1(Tbl[i], List[i])
			else
				Object.assign(Copy, { [i] = List[i] })
			end
		elseif Array.isArray(List[i]) then
			Copy[i] = deepMergeArray(Tbl[i], List[i])
		else
			Object.assign(Copy, { [i] = List[i] })
		end
	end
	return Copy
end

return {
	testNameToKey = function(Text, Text1): string
		return Text .. " " .. Text1
	end,
	keyToTestName = function(Text: string): string
		-- upvalues: ErrorFunction (copy)
		if not Text:match(" %d+$") then
			error(ErrorFunction("Snapshot keys must end with a number."))
		end
		return Text:gsub(" %d+$", "")
	end,
	getSnapshotData = function(p2, p3)
		local Data = {}
		local Dirty = false
		pcall(function()
			-- upvalues: p2 (copy), Data (ref)
			if p2 then
				Data = require(p2)
			end
		end)
		
		return { data = Data, dirty = Dirty }
	end,
	addExtraLineBreaks = function(Text)
		return if Text:match("\n") then "\n" .. Text .. "\n" else Text
	end,
	removeExtraLineBreaks = function(Text: string): string
		-- upvalues: String1 (copy)
		return if Text:len() > 2 and String1.startsWith(Text, "\n") and String1.endsWith(Text, "\n") then Text:sub(2, -2) else Text
	end,
	serialize = serialize,
	minify = function(p2)
		-- upvalues: FormatFunction (copy), GetSerializersFunction (copy)
		return FormatFunction(p2, {
			escapeRegex = true,
			min = true,
			printFunctionName = false,
			plugins = GetSerializersFunction()
		})
	end,
	deserializeString = function(Text: string): string
		return (string.gsub(string.gsub(string.sub(Text, 2, -2), "\\\\", "\\"), "\\\"", "\""))
	end,
	escapeBacktickString = function(p2)
		return p2
	end,
	saveSnapshotFile = function(p2, p3)
		-- upvalues: Object (copy), Callback (ref), FileSystemServiceDataModelService (copy), ErrorFunction (copy), EnsureDirectoryExistsFunction (copy)
		local List = {
			"-- Jest Roblox Snapshot v1, http://roblox.github.io/jest-roblox/snapshot-testing",
			"local exports = {}"
		}
		local Iterator = ipairs
		local KeysResult = Object.keys(p2)
		
		local function padnum(Text: string): string
			return ("%03d%s"):format(string.len(Text), Text)
		end
		
		table.sort(KeysResult, function(A, B): boolean
			-- upvalues: padnum (copy)
			return tostring(A):gsub("%d+", padnum) < tostring(B):gsub("%d+", padnum)
		end)
		
		for _, value in Iterator(KeysResult) do
			table.insert(List, "exports[ [=[" .. value .. "]=] ] = " .. ("[=[\n" .. Callback(p2[value]) .. "]=]") .. "\n")
		end
		table.insert(List, "return exports")
		
		if not FileSystemServiceDataModelService then
			error(ErrorFunction("Attempting to save snapshots in an environment where FileSystemService is inaccessible."))
		end
		EnsureDirectoryExistsFunction(p3)
		FileSystemServiceDataModelService:WriteFile(p3, table.concat(List, "\n") .. "\n")
	end,
	deepMerge = Callback1,
	removeSnapshotFile = function(Text)
		-- upvalues: FileSystemServiceDataModelService (copy), ErrorFunction (copy)
		if not FileSystemServiceDataModelService then
			error(ErrorFunction("Attempting to save snapshots in an environment where FileSystemService is inaccessible."))
		end
		if not FileSystemServiceDataModelService:IsRegularFile(Text) then
			error(ErrorFunction(Text .. " is not a path to a .snap.lua file"))
		end
		FileSystemServiceDataModelService:Remove(Text)
	end
}