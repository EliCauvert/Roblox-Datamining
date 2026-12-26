-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.5ms ]]

local Parent = script.Parent
local _ = require(Parent.Types)
local AppendModule = require(Parent.append)
local AssignModule = require(Parent.assign)
local CyclesModule = require(Parent.cycles)
local IncludesModule = require(Parent.includes)
local JoinModule = require(Parent.join)
local MapModule = require(Parent.map)
local KeysModule = require(Parent.keys)
local SliceModule = require(Parent.slice)
local ConcatFunction = table.concat
local InsertFunction = table.insert
local SortFunction = table.sort

local function indentLines(p1, Indent)
	-- upvalues: MapModule (copy)
	return MapModule(p1, function(Text): string
		-- upvalues: Indent (copy)
		return Indent .. Text
	end)
end

local function sortObjectKeys(p1)
	-- upvalues: KeysModule (copy), SortFunction (copy)
	local KeysModuleResult = KeysModule(p1)
	SortFunction(KeysModuleResult, function(p2, p3): boolean
		return if type(p2) == "number" and type(p3) == "number" then p2 < p3 else tostring(p2) < tostring(p3)
	end)
	
	return KeysModuleResult
end

local function constructValueOptions(p1, p2)
	-- upvalues: AssignModule (copy), CyclesModule (copy)
	return (AssignModule({ indent = "\t", depth = 2, visited = {} }, p1, {
		depth = p1.depth and p1.depth - 1 or nil,
		cycles = p1.cycles or CyclesModule(p2, p1.depth, {
			nextRef = 0,
			visited = {},
			refs = {},
			depth = p1.depth,
			omit = p1.omit or {}
		})
	}))
end

local function insertClosedBracket(p1, p2, p3)
	-- upvalues: InsertFunction (copy)
	if not p2 then
		p1[#p1] = ("%s}"):format(p1[#p1])
		
		return
	end
	if p3 then
		p1[#p1] ..= "}"
	else
		InsertFunction(p1, "}")
	end
end

local Callback = nil

local function prettyLines(p1, p2)
	-- upvalues: constructValueOptions (copy), JoinModule (copy), KeysModule (copy), SortFunction (copy), IncludesModule (copy), AppendModule (copy), indentLines (copy), prettyLines (copy), MapModule (copy), SliceModule (copy), Callback (ref), InsertFunction (copy)
	local p3 = p2 or {}
	
	if type(p1) ~= "table" then
		return if type(p1) == "string" and p3 and not p3.noQuotes then { ("\"%s\""):format(p1) } else { (tostring(p1)) }
	end
	local ConstructValueOptionsResult = constructValueOptions(p3, p1)
	
	if ConstructValueOptionsResult.depth == -1 then
		return { "..." }
	end
	if ConstructValueOptionsResult.visited[p1] then
		return { "&" .. ConstructValueOptionsResult.cycles.refs[p1] }
	end
	ConstructValueOptionsResult.visited[p1] = true
	local Multiline = ConstructValueOptionsResult.multiline
	local Str: string = if Multiline then "," else ", "
	local Ref = ConstructValueOptionsResult.cycles.refs[p1]
	local List = { (Ref and ("<%s>"):format(Ref) or "") .. "{" }
	local JoinModuleResult = JoinModule(ConstructValueOptionsResult, { noQuotes = true, multiline = false })
	local A = 0
	local Flag = true
	local KeysModuleResult = KeysModule(p1)
	SortFunction(KeysModuleResult, function(p4, p5): boolean
		return if type(p4) == "number" and type(p5) == "number" then p4 < p5 else tostring(p4) < tostring(p5)
	end)
	
	if #p1 > 0 and ConstructValueOptionsResult.arrayLength then
		List[1] = ("#%d %s"):format(#p1, List[1])
	end
	for _, Value in ipairs(KeysModuleResult) do
		if type(Value) == "number" and Value == A + 1 then
			A = Value
		end
		if not ConstructValueOptionsResult.omit or not IncludesModule(ConstructValueOptionsResult.omit, Value) then
			local v1 = p1[Value]
			local IsValueBelow: boolean = type(Value) == "number" and (Value >= 1 and A >= Value)
			
			if Flag then
				Flag = false
			else
				List[#List] ..= Str
			end
			if Multiline then
				if IsValueBelow then
					AppendModule(List, indentLines(prettyLines(v1, ConstructValueOptionsResult), ConstructValueOptionsResult.indent))
				else
					local Indent = ConstructValueOptionsResult.indent
					local MapModuleResult = MapModule(prettyLines(Value, JoinModuleResult), function(Text): string
						-- upvalues: Indent (copy)
						return Indent .. Text
					end)
					local PrettyLinesResult = prettyLines(v1, ConstructValueOptionsResult)
					local Indent1 = ConstructValueOptionsResult.indent
					local MapModuleResult1 = MapModule(SliceModule(PrettyLinesResult, 2), function(Text): string
						-- upvalues: Indent1 (copy)
						return Indent1 .. Text
					end)
					MapModuleResult[#MapModuleResult] = ("%s = %s"):format(MapModuleResult[#MapModuleResult], PrettyLinesResult[1])
					AppendModule(List, MapModuleResult)
					AppendModule(List, MapModuleResult1)
				end
			elseif IsValueBelow then
				List[#List] ..= Callback(v1, ConstructValueOptionsResult)
			else
				List[#List] ..= Callback(Value, JoinModuleResult) .. " = " .. Callback(v1, ConstructValueOptionsResult)
			end
		end
	end
	if not Multiline then
		List[#List] = ("%s}"):format(List[#List])
		
		return List
	elseif Flag then
		List[#List] ..= "}"
		
		return List
	else
		InsertFunction(List, "}")
		
		return List
	end
end

Callback = function(p4, p5)
	-- upvalues: ConcatFunction (copy), prettyLines (copy)
	return ConcatFunction(prettyLines(p4, p5), "\n")
end

return Callback