local Parent = script.Parent
local Parent1 = Parent.Parent
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Error = LuauPolyfillModule.Error
local InstanceofFunction = LuauPolyfillModule.instanceof
local Object = LuauPolyfillModule.Object
local RegExpModule = require(Parent1.RegExp)
local RobloxSharedModule = require(Parent1.RobloxShared)
local EqualsFunction = require(Parent.jasmineUtils).equals
local Callback = nil

local function getPath(LastTraversedObject, Entry)
	-- upvalues: Array (copy), Callback (ref), getPath (copy)
	if not Array.isArray(Entry) then
		Entry = Callback(Entry)
	end
	if #Entry <= 0 then
		return {
			lastTraversedObject = nil,
			traversedPath = {},
			value = LastTraversedObject
		}
	end
	local v1 = #Entry == 1
	local Entry1 = Entry[1]
	local Success, Result = pcall(function()
		-- upvalues: LastTraversedObject (copy), Entry1 (copy)
		return LastTraversedObject[Entry1]
	end)
	
	if not Success or not v1 and Result == nil then
		return {
			hasEndProp = false,
			lastTraversedObject = LastTraversedObject,
			traversedPath = {}
		}
	end
	local Path = getPath(Result, Array.slice(Entry, 2))
	
	if Path.lastTraversedObject == nil then
		Path.lastTraversedObject = LastTraversedObject
	end
	table.insert(Path.traversedPath, 1, Entry1)
	
	if v1 then
		Path.hasEndProp = Result ~= nil
		
		if not Path.hasEndProp then
			Array.shift(Path.traversedPath)
		end
	end
	return Path
end

local GetObjectSubset = RobloxSharedModule.expect.getObjectSubset
local IterableEquality = RobloxSharedModule.expect.iterableEquality
local SubsetEquality = RobloxSharedModule.expect.subsetEquality

local function typeEquality(p1, p2)
	return if p1 == nil or p2 == nil then nil else typeof(p1) == typeof(p2) and (if getmetatable(p1) or getmetatable(p2) then if getmetatable(p1) and getmetatable(p2) and getmetatable(p1).__index and getmetatable(p2).__index and getmetatable(p1).__index == getmetatable(p2).__index then nil else false else nil)
end

Callback = function(Text: string)
	-- upvalues: RegExpModule (copy)
	local v1 = RegExpModule("[^.[\\]]+|(?=(?:\\.)(?:\\.|$))")
	local List = {}
	
	if Text:sub(1, 1) == "." then
		table.insert(List, "")
	end
	local Total = 0
	local Text1 = Text
	local ExecResult = v1:exec(Text1)
	while ExecResult ~= nil and Total < #Text do
		local ExecResultEntry = ExecResult[1]
		local NewIndex = ExecResult.index + #ExecResultEntry
		local NewTotal = Total + ExecResult.index
		
		if Text:sub(NewTotal - 1, NewTotal - 1) == "[" then
			local Number: number? = tonumber(ExecResultEntry, 10)
			
			if Number then
				table.insert(List, Number)
			else
				table.insert(List, ExecResultEntry)
			end
		else
			table.insert(List, ExecResultEntry)
		end
		Total += NewIndex
		Text1 = Text1:sub(NewIndex + 1)
		ExecResult = v1:exec(Text1)
	end
	return List
end

return {
	getPath = getPath,
	getObjectSubset = GetObjectSubset,
	iterableEquality = IterableEquality,
	subsetEquality = SubsetEquality,
	typeEquality = typeEquality,
	sparseArrayEquality = function(p1, p2)
		-- upvalues: Array (copy), Object (copy), EqualsFunction (copy), typeEquality (copy)
		if Array.isArray(p1) and Array.isArray(p2) then
			local KeysResult = Object.keys(p1)
			local KeysResult1 = Object.keys(p2)
			
			return EqualsFunction(p1, p2, { typeEquality }, true) and EqualsFunction(KeysResult, KeysResult1)
		else
			return nil
		end
	end,
	partition = function(List, Callback)
		local list = { {}, {} }
		
		for _, value in ipairs(List) do
			table.insert(list[if Callback(value) then 1 else 2], value)
		end
		return list
	end,
	pathAsArray = Callback,
	isError = function(p1)
		-- upvalues: InstanceofFunction (copy), Error (copy)
		return InstanceofFunction(p1, Error)
	end,
	emptyObject = function(p1): boolean
		-- upvalues: Object (copy)
		return typeof(p1) == "table" and #Object.keys(p1) == 0
	end,
	isOneline = function(p1, p2): boolean
		return typeof(p1) == "string" and typeof(p2) == "string" and (not p2:match("[\r\n]") or not p1:match("[\r\n]"))
	end
}