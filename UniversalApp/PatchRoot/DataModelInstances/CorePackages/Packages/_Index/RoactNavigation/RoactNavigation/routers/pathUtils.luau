-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.2ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local Parent2 = Parent1.Parent
local LuauPolyfillModule = require(Parent2.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object
local String1 = LuauPolyfillModule.String
local RegExpModule = require(Parent2.RegExp)
local InvariantModule = require(Parent1.utils.invariant)
local NavigationActionsModule = require(Parent1.NavigationActions)
local PathToRegexpModule = require(Parent.pathToRegexp)
local CompileFunction = PathToRegexpModule.compile
local PathToRegexpFunction = PathToRegexpModule.pathToRegexp
local QueryStringModule = require(Parent.queryString)
local ChildIsScreenRouterSymbolRobloxModule = require(Parent:FindFirstChild("ChildIsScreenRouterSymbol.roblox"))
local NullPathSymbolRobloxModule = require(Parent:FindFirstChild("NullPathSymbol.roblox"))
local DecodeURIComponentModule = require(Parent.decodeURIComponent)

local function getRestOfPath(p1, p2)
	-- upvalues: Array (copy)
	return p1[Array.findIndex(p2, function(p3): boolean
		return p3.pattern == ".*"
	end) + 1]
end

local function determineDelimiter(p1, Entry)
	-- upvalues: Array (copy), String1 (copy)
	if not Array.isArray(Entry) then
		return Entry
	end
	if #Entry == 1 then
		return Entry[1]
	end
	for _, Value in Entry do
		if String1.startsWith(p1, Value) then
			return Value
		end
	end
	return nil
end

local Module = {
	getParamsFromPath = function(Tbl, ExecResult, ExactReKeys)
		-- upvalues: Array (copy), DecodeURIComponentModule (copy)
		return (Array.reduce(Array.slice(ExecResult, 2), function(p2, p3, p4)
			-- upvalues: ExactReKeys (copy), DecodeURIComponentModule (upval)
			local ExactReKey = ExactReKeys[p4]
			
			if not ExactReKey or ExactReKey.pattern == ".*" then
				return p2
			end
			local Name = ExactReKey.name
			local v1 = nil
			
			if p3 then
				local Success, Result = pcall(DecodeURIComponentModule, p3)
				
				if Success then
					v1 = Result
				end
			end
			p2[Name] = v1 or p3
			
			return p2
		end, table.clone(Tbl)))
	end,
	urlToPathAndParams = function(p2, p3)
		-- upvalues: RegExpModule (copy), QueryStringModule (copy), determineDelimiter (copy)
		local ExecResult = RegExpModule("^(.*)\\?(.*)$"):exec(p2)
		local Text = if ExecResult then ExecResult[2] else p2
		local ParseResult = QueryStringModule.parse(if ExecResult then ExecResult[3] else {})
		local DetermineDelimiterResult = determineDelimiter(Text, p3)
		
		if DetermineDelimiterResult == nil or DetermineDelimiterResult == "" then
			DetermineDelimiterResult = "://"
		end
		local Part = string.split(Text, DetermineDelimiterResult)[2]
		
		if Part == nil then
			Part = Text
		end
		if Part == "/" then
			Part = ""
		end
		if string.sub(Part, -1, -1) == "/" then
			Part = string.sub(Part, 1, -2)
		end
		return { path = Part, params = ParseResult }
	end
}

function Module.createPathParser(List, p2, p3)
	-- upvalues: NullPathSymbolRobloxModule (copy), InvariantModule (copy), PathToRegexpFunction (copy), CompileFunction (copy), Object (copy), Array (copy), NavigationActionsModule (copy), Module (copy), ChildIsScreenRouterSymbolRobloxModule (copy)
	local Paths = p3.paths or {}
	local DisableRouteNamePaths = p3.disableRouteNamePaths
	local T = {}
	local EntriesResult = {}
	
	for i in List do
		local NullPathSymbolRobloxModule1 = nil
		
		if Paths[i] == nil then
			if type(p2[i]) == "table" then
				NullPathSymbolRobloxModule1 = p2[i].path
			end
		else
			NullPathSymbolRobloxModule1 = Paths[i]
		end
		if NullPathSymbolRobloxModule1 == nil then
			NullPathSymbolRobloxModule1 = if DisableRouteNamePaths then NullPathSymbolRobloxModule else i
		end
		InvariantModule(NullPathSymbolRobloxModule1 == NullPathSymbolRobloxModule or type(NullPathSymbolRobloxModule1) == "string", "Route path for %s must be specified as a string, or RoactNavigation.NoPath.", i)
		local IsNotNullPathSymbolRobloxModuleMatch = NullPathSymbolRobloxModule1 ~= NullPathSymbolRobloxModule
		local ExactReKeys = {}
		local ExtendedPathReKeys = {}
		local IsNullPathSymbolRobloxModuleMatch: boolean = NullPathSymbolRobloxModule1 == "" or not IsNotNullPathSymbolRobloxModuleMatch
		T[i] = {
			exactRe = if IsNotNullPathSymbolRobloxModuleMatch then PathToRegexpFunction(NullPathSymbolRobloxModule1, ExactReKeys) else nil,
			exactReKeys = ExactReKeys,
			extendedPathRe = PathToRegexpFunction(if IsNullPathSymbolRobloxModuleMatch then "(.*)" else ("%s/(.*)"):format(NullPathSymbolRobloxModule1), ExtendedPathReKeys),
			extendedPathReKeys = ExtendedPathReKeys,
			isWildcard = IsNullPathSymbolRobloxModuleMatch,
			toPath = NullPathSymbolRobloxModule1 == NullPathSymbolRobloxModule and function(): string
				return ""
			end or CompileFunction(NullPathSymbolRobloxModule1)
		}
	end
	EntriesResult = Object.entries(T)
	
	return {
		getActionForPathAndParams = function(p4: string, p5)
			-- upvalues: EntriesResult (ref), List (copy), Array (upval), NavigationActionsModule (upval), Module (upval)
			if p4 == nil then
				p4 = ""
			end
			if p5 == nil then
				p5 = {}
			end
			local RouteName = nil
			local ExactReKeys = nil
			local ExecResult = nil
			local ExtendedPathRe = nil
			local ExtendedPathReKeys = nil
			local Item = nil
			for _, Value in EntriesResult do
				RouteName = Value[1]
				local v1 = Value[2]
				local ExactRe = v1.exactRe
				ExactReKeys = v1.exactReKeys
				ExtendedPathRe = v1.extendedPathRe
				ExtendedPathReKeys = v1.extendedPathReKeys
				Item = List[RouteName]
				ExecResult = ExactRe and ExactRe:exec(p4)
				
				if ExecResult and ExecResult.n ~= 0 then
					local ExecResult1 = ExtendedPathRe and ExtendedPathRe:exec(p4)
					local ActionForPathAndParams = if ExecResult1 and Item then Item.getActionForPathAndParams(ExecResult1[Array.findIndex(ExtendedPathReKeys, function(p6): boolean
						return p6.pattern == ".*"
					end) + 1], p5) else nil
					
					return NavigationActionsModule.navigate({
						routeName = RouteName,
						params = Module.getParamsFromPath(p5, ExecResult, ExactReKeys),
						action = ActionForPathAndParams
					})
				end
			end
			local RouteName1 = nil
			local ExtendedPathReKeys1 = nil
			local ExecResult2 = nil
			local ActionForPathAndParams = nil
			for _, Value1 in EntriesResult do
				RouteName1 = Value1[1]
				local v2 = Value1[2]
				local ExtendedPathRe1 = v2.extendedPathRe
				ExtendedPathReKeys1 = v2.extendedPathReKeys
				local Item1 = List[RouteName1]
				ExecResult2 = ExtendedPathRe1 and ExtendedPathRe1:exec(p4)
				
				if ExecResult2 and ExecResult2.n ~= 0 then
					local ExecResultEntry = ExecResult2[Array.findIndex(ExtendedPathReKeys1, function(p6): boolean
						return p6.pattern == ".*"
					end) + 1]
					ActionForPathAndParams = if Item1 then Item1.getActionForPathAndParams(ExecResultEntry, p5) else nil
					
					if ActionForPathAndParams then
						return NavigationActionsModule.navigate({
							routeName = RouteName1,
							params = Module.getParamsFromPath(p5, ExecResult2, ExtendedPathReKeys1),
							action = ActionForPathAndParams
						})
					end
				end
			end
			return nil
		end,
		getPathAndParamsForRoute = function(p6)
			-- upvalues: List (copy), T (copy), Array (upval), Object (upval), ChildIsScreenRouterSymbolRobloxModule (upval)
			local RouteName = p6.routeName
			local Params = p6.params
			local Item = List[RouteName]
			local Entry = T[RouteName]
			local ExactReKeys = Entry.exactReKeys
			local Path = Entry.toPath(Params)
			local Params1 = {}
			
			if Params then
				for _, Value in Array.filter(Object.keys(Params), function(Name): boolean
					-- upvalues: Array (upval), ExactReKeys (copy)
					return not Array.find(ExactReKeys, function(p7): boolean
						-- upvalues: Name (copy)
						return p7.name == Name
					end)
				end) do
					Params1[Value] = Params[Value]
				end
			end
			if Item and Item ~= ChildIsScreenRouterSymbolRobloxModule then
				local PathAndParamsForState = Item.getPathAndParamsForState(p6)
				
				return {
					path = if Path and Path ~= "" then ("%s/%s"):format(Path, PathAndParamsForState.path) else PathAndParamsForState.path,
					params = if PathAndParamsForState.params then Object.assign(Params1, PathAndParamsForState.params) else Params1
				}
			else
				return { path = Path, params = Params1 }
			end
		end
	}
end

return Module