-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local ScriptProfilerService = game:GetService("ScriptProfilerService")
local Players = game:GetService("Players")
local Module = {}
Module.__index = Module

function Module.new(Callback)
	-- upvalues: Module (copy), Players (copy), ScriptProfilerService (copy)
	local Meta = setmetatable({}, Module)
	Meta._isProfiling = false
	Meta._isClient = false
	Meta._player = Players.LocalPlayer
	Meta._connection = if Callback then ScriptProfilerService.OnNewData:Connect(function(Player, JsonString)
		-- upvalues: Callback (copy)
		local HasPlayer = Player ~= nil
		
		if Callback then
			Callback(HasPlayer, JsonString)
		end
	end) else nil
	
	return Meta
end

function Module:ClientStart(Player)
	-- upvalues: ScriptProfilerService (copy)
	if not self._isProfiling then
		ScriptProfilerService:ClientStart(self._player, Player or 1000)
		self._isProfiling = true
		self._isClient = true
	end
end

function Module:ClientStop()
	-- upvalues: ScriptProfilerService (copy)
	if self._isProfiling and self._isClient then
		ScriptProfilerService:ClientStop(self._player)
		ScriptProfilerService:ClientRequestData(self._player)
		self._isProfiling = false
		self._isClient = false
	end
end

function Module:ServerStart(p1)
	-- upvalues: ScriptProfilerService (copy)
	if not self._isProfiling then
		ScriptProfilerService:ServerStart(p1 or 1000)
		self._isProfiling = true
		self._isClient = false
	end
end

function Module:ServerStop()
	-- upvalues: ScriptProfilerService (copy)
	if self._isProfiling and not self._isClient then
		ScriptProfilerService:ServerStop()
		ScriptProfilerService:ServerRequestData()
		self._isProfiling = false
	end
end

function Module:IsProfiling()
	return self._isProfiling
end

function Module:Disconnect()
	if self._connection then
		self._connection:Disconnect()
		self._connection = nil
	end
end

return Module