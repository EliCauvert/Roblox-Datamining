-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local ScriptProfilerService = game:GetService("ScriptProfilerService")
local FFlagCoreScriptsProfilerGuardMissingNodesModule = require(script.Parent.Flags.FFlagCoreScriptsProfilerGuardMissingNodes)
local Module = {}
Module.__index = Module

function Module.new(JsonString)
	-- upvalues: Module (copy), ScriptProfilerService (copy)
	local Meta = setmetatable({ _data = nil }, Module)
	local Success, Result = pcall(function()
		-- upvalues: ScriptProfilerService (upval), JsonString (copy)
		return ScriptProfilerService:DeserializeJSON(JsonString)
	end)
	
	if Success then
		Meta._data = Result
		
		return Meta
	else
		warn("[ProfilerDataParser] Failed to deserialize JSON:", Result)
		
		return Meta
	end
end

function Module.getFunctionById(p1, p2)
	return if p1._data then p1._data.Functions[p2] else nil
end

function Module:getNodeById(p1)
	local Data = self._data
	
	return if Data then Data.Nodes[p1] else nil
end

function Module:getSessionDuration()
	local Data = self._data
	
	if Data then
		local SessionStartTime = Data.SessionStartTime
		local SessionEndTime = Data.SessionEndTime
		
		return if SessionStartTime and SessionEndTime then SessionEndTime - SessionStartTime else nil
	else
		return nil
	end
end

function Module.getTotalFunctions(p1): number
	return if p1._data then #p1._data.Functions else 0
end

function Module:getTotalNodes(): number
	local Data = self._data
	
	return if Data then #Data.Nodes else 0
end

function Module:parsePackageName(): string
	if not self or self == "" then
		return "Unknown"
	end
	local Match: string? = string.match(self, "^CorePackages%.Packages%._Index%.([^%.%-]+)")
	
	if Match then
		return Match
	end
	local Match1: string? = string.match(self, "^CorePackages%.Workspace%.Packages%._Workspace%.([^%.]+)")
	
	if Match1 then
		return Match1
	elseif string.match(self, "^CoreGui%.RobloxGui") then
		return self:match("^CoreGui%.RobloxGui%.(.*)")
	else
		return if string.match(self, "^Players%.") then if string.match(self, "CameraModule") then "CameraModule" elseif string.match(self, "ControlModule") then "ControlModule" else "Players" else "Unknown"
	end
end

function Module:getPackageStatistics()
	-- upvalues: FFlagCoreScriptsProfilerGuardMissingNodesModule (copy), Module (copy)
	if not self._data then
		return {}
	end
	local T = {}
	local ParsePackageNameResult = nil
	local Node = nil
	
	for _, Category in self._data.Categories do
		local Node1 = self._data.Nodes[Category.NodeId]
		
		if not FFlagCoreScriptsProfilerGuardMissingNodesModule or Node1 ~= nil and Node1.Children ~= nil then
			for _, Child in Node1.Children do
				Node = self._data.Nodes[Child]
				
				if not FFlagCoreScriptsProfilerGuardMissingNodesModule or Node ~= nil and Node.Children ~= nil then
					for i, _ in Node.Children do
						local Number: number? = tonumber(i)
						
						if not Number then break end
						local Function = self._data.Functions[Number]
						
						if not Function then break end
						ParsePackageNameResult = Module.parsePackageName(Function.Source)
						
						if not ParsePackageNameResult then break end
						if not T[ParsePackageNameResult] then
							T[ParsePackageNameResult] = { count = 0, totalDuration = 0 }
						end
						local Entry = T[ParsePackageNameResult]
						Entry.count += 1
						local Entry1 = T[ParsePackageNameResult]
						Entry1.totalDuration += Node.TotalDuration
						break
					end
				end
			end
		end
	end
	return T
end

return Module