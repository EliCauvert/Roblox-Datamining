-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.7ms ]]

local CorescriptMemoryPeriodSeconds = game:DefineFastInt("CorescriptMemoryPeriodSeconds", 30)
local FFlagEnableCorescriptMemoryTrackerModule = require(script.Parent.Parent.Flags.FFlagEnableCorescriptMemoryTracker)
local EnableMemorySnapshotCategories = game:DefineFastFlag("EnableMemorySnapshotCategories", false)
local StatsService = game:GetService("Stats")
local TelemetryService = game:GetService("TelemetryService")
local DeviceTier = require(script:FindFirstAncestor("Memory").Parent.Devices).DeviceTier
local MemoryScopeModule = require(script.Parent.MemoryScope)

local function GetMemoryPerformanceStatsItem() --[[ Line: 20 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: StatsService (copy)
	local PerformanceStats = StatsService and StatsService:FindFirstChild("PerformanceStats")
	
	return if PerformanceStats then PerformanceStats:FindFirstChild("Memory") else nil
end

local function GetChildValue(p1, Text: string): string
	if Text == nil then
		return (tostring(p1:GetValue()))
	end
	local Object = p1
	
	for _, ChildName in ipairs(string.split(Text, "#")) do
		local Child = Object:FindFirstChild(ChildName)
		
		if not Child or not Child:IsA("StatsItem") then
			return "-1"
		end
		Object = Child
	end
	return (tostring(Object:GetValue()))
end

local function GetLuaHeapMb(): string
	local Success, Result = pcall(gcinfo)
	
	if Success and Result then
		return string.format("%.2f", Result / 1024)
	else
		return "-1"
	end
end

local function GetCorescriptMemory()
	-- upvalues: StatsService (copy), GetMemoryPerformanceStatsItem (copy)
	local MemoryPerformanceStatsItem = GetMemoryPerformanceStatsItem()
	
	if MemoryPerformanceStatsItem then
		for _, StatsItem in MemoryPerformanceStatsItem:GetChildren() do
			if StatsItem:IsA("StatsItem") and StatsItem.DisplayName == "CoreScriptMemory" then
				return StatsItem:GetValue()
			end
		end
	end
	return nil
end

local Config = {
	eventName = "CorescriptMemory",
	throttlingPercentage = 10000,
	description = "Memory consumption for corescript, in MB",
	links = "https://docs.google.com/document/d/1BEOgxPzSelCLEHdrHdD_8Kh4ssIcGLlndDXrLmIBNmk",
	backends = { "RobloxTelemetryStat" },
	lastUpdated = { 2025, 7, 16 }
}
local Config1 = {
	eventName = "CorescriptSessionMaxMemory",
	throttlingPercentage = 10000,
	description = "Maximum memory consumption for corescript in the session, in MB",
	links = "https://docs.google.com/document/d/1BEOgxPzSelCLEHdrHdD_8Kh4ssIcGLlndDXrLmIBNmk",
	backends = { "RobloxTelemetryStat" },
	lastUpdated = { 2025, 7, 16 }
}
local Config2 = {
	eventName = "CorescriptSessionAvgMemory",
	throttlingPercentage = 10000,
	description = "Average memory consumption for corescript in the session, in MB",
	links = "https://docs.google.com/document/d/1BEOgxPzSelCLEHdrHdD_8Kh4ssIcGLlndDXrLmIBNmk",
	backends = { "RobloxTelemetryStat" },
	lastUpdated = { 2026, 3, 4 }
}
local Module = {}
Module.__index = Module

function Module.new(Context, MemoryScope)
	-- upvalues: Module (copy)
	return (setmetatable({
		memoryMb = 0,
		maxMemoryMb = 0,
		avgMemoryMb = 0,
		sampleCount = 0,
		status = 2,
		loggingTask = nil,
		context = Context,
		memoryScope = MemoryScope
	}, Module))
end

function Module:start()
	-- upvalues: CorescriptMemoryPeriodSeconds (copy), GetCorescriptMemory (copy)
	self.status = 1
	self.loggingTask = task.delay(CorescriptMemoryPeriodSeconds, function()
		-- upvalues: GetCorescriptMemory (upval), self (copy)
		local CorescriptMemory: number = GetCorescriptMemory()
		
		if CorescriptMemory then
			self.maxMemoryMb = math.max(CorescriptMemory, self.maxMemoryMb)
			self.sampleCount += 1
			self.avgMemoryMb += (CorescriptMemory - self.avgMemoryMb) / self.sampleCount
			self:report(self.context, CorescriptMemory)
		end
		if self.status == 1 then
			self:start()
		end
	end)
end

function Module:pause()
	if self.loggingTask then
		task.cancel(self.loggingTask)
		self.loggingTask = nil
	end
	self.status = 2
end

function Module:resume()
	if self.status == 2 then
		self:start()
	end
end

function Module:destroy()
	if self.loggingTask then
		task.cancel(self.loggingTask)
		self.loggingTask = nil
	end
	self.status = 3
	
	if self.maxMemoryMb > 0 then
		self:reportMaxMemoryUsed(self.context, self.maxMemoryMb)
	end
	if self.sampleCount > 0 then
		self:reportAvgMemoryUsed(self.context, self.avgMemoryMb)
	end
end

function Module:_buildCustomFields(Context)
	-- upvalues: DeviceTier (copy)
	return {
		deviceTier = DeviceTier.GetDeviceMemoryTier(),
		context = Context,
		memoryScope = self.memoryScope
	}
end

function Module:report(Context, Value)
	-- upvalues: TelemetryService (copy), Config (copy)
	TelemetryService:LogStat(Config, { customFields = self:_buildCustomFields(Context) }, Value)
end

function Module:reportMaxMemoryUsed(Context, MaxMemoryMb)
	-- upvalues: MemoryScopeModule (copy), TelemetryService (copy), Config1 (copy)
	if self.memoryScope ~= MemoryScopeModule.UniversalApp then
		TelemetryService:LogStat(Config1, { customFields = self:_buildCustomFields(Context) }, MaxMemoryMb)
	end
end

function Module:reportAvgMemoryUsed(Context, AvgMemoryMb)
	-- upvalues: MemoryScopeModule (copy), TelemetryService (copy), Config2 (copy)
	if self.memoryScope ~= MemoryScopeModule.UniversalApp then
		TelemetryService:LogStat(Config2, { customFields = self:_buildCustomFields(Context) }, AvgMemoryMb)
	end
end

function Module.getSnapshot()
	-- upvalues: StatsService (copy), GetChildValue (copy), EnableMemorySnapshotCategories (copy), GetMemoryPerformanceStatsItem (copy)
	local MemoryPerformanceStatsItem = GetMemoryPerformanceStatsItem()
	
	if not MemoryPerformanceStatsItem then
		local Success, Result = pcall(gcinfo)
		
		return {
			luaHeapMb = if Success and Result then string.format("%.2f", Result / 1024) else "-1"
		}
	end
	local Success1, Result1 = pcall(gcinfo)
	local Data = {
		luaHeapMb = if Success1 and Result1 then string.format("%.2f", Result1 / 1024) else "-1",
		totalMemory = tostring(MemoryPerformanceStatsItem:GetValue()),
		coreMemory = GetChildValue(MemoryPerformanceStatsItem, "CoreMemory"),
		placeMemory = GetChildValue(MemoryPerformanceStatsItem, "PlaceMemory"),
		placeLuaHeap = GetChildValue(MemoryPerformanceStatsItem, "PlaceMemory#LuaHeap"),
		coreScriptMemory = GetChildValue(MemoryPerformanceStatsItem, "CoreScriptMemory"),
		untrackedMemory = GetChildValue(MemoryPerformanceStatsItem, "UntrackedMemory")
	}
	
	if EnableMemorySnapshotCategories then
		Data.placeInstances = GetChildValue(MemoryPerformanceStatsItem, "PlaceMemory#Instances")
		Data.placeSignals = GetChildValue(MemoryPerformanceStatsItem, "PlaceMemory#Signals")
		Data.placeScript = GetChildValue(MemoryPerformanceStatsItem, "PlaceMemory#Script")
		Data.placePhysicsCollision = GetChildValue(MemoryPerformanceStatsItem, "PlaceMemory#PhysicsCollision")
		Data.placeGraphicsSolidModels = GetChildValue(MemoryPerformanceStatsItem, "PlaceMemory#GraphicsSolidModels")
		Data.placeGraphicsMeshParts = GetChildValue(MemoryPerformanceStatsItem, "PlaceMemory#GraphicsMeshParts")
		Data.placeGraphicsParticles = GetChildValue(MemoryPerformanceStatsItem, "PlaceMemory#GraphicsParticles")
		Data.placeGraphicsTerrain = GetChildValue(MemoryPerformanceStatsItem, "PlaceMemory#GraphicsTerrain")
		Data.placeGraphicsTexture = GetChildValue(MemoryPerformanceStatsItem, "PlaceMemory#GraphicsTexture")
		Data.placeGraphicsTextureCharacter = GetChildValue(MemoryPerformanceStatsItem, "PlaceMemory#GraphicsTextureCharacter")
		Data.placeSounds = GetChildValue(MemoryPerformanceStatsItem, "PlaceMemory#Sounds")
		Data.placeTerrainVoxels = GetChildValue(MemoryPerformanceStatsItem, "PlaceMemory#TerrainVoxels")
		Data.placeGui = GetChildValue(MemoryPerformanceStatsItem, "PlaceMemory#Gui")
		Data.placeAnimation = GetChildValue(MemoryPerformanceStatsItem, "PlaceMemory#Animation")
		Data.placeNavigation = GetChildValue(MemoryPerformanceStatsItem, "PlaceMemory#Navigation")
		Data.coreRenderTarget = GetChildValue(MemoryPerformanceStatsItem, "CoreMemory#render/target")
		Data.coreRenderGpuGeomMgr = GetChildValue(MemoryPerformanceStatsItem, "CoreMemory#render/gpu_geom_mgr")
		Data.coreRenderTextureLocal = GetChildValue(MemoryPerformanceStatsItem, "CoreMemory#render/texture/local")
		Data.coreRenderFonts = GetChildValue(MemoryPerformanceStatsItem, "CoreMemory#render/fonts")
		Data.coreRenderLightgrid = GetChildValue(MemoryPerformanceStatsItem, "CoreMemory#render/lightgrid")
		Data.coreGuiFontData = GetChildValue(MemoryPerformanceStatsItem, "CoreMemory#gui/FontData")
		Data.coreRenderEnvmap = GetChildValue(MemoryPerformanceStatsItem, "CoreMemory#render/envmap")
		Data.coreRenderShader = GetChildValue(MemoryPerformanceStatsItem, "CoreMemory#render/shader")
		Data.coreRenderSystem = GetChildValue(MemoryPerformanceStatsItem, "CoreMemory#render/system")
		Data.coreDynamicTexture = GetChildValue(MemoryPerformanceStatsItem, "CoreMemory#dynamic/texture")
		Data.coreDynamicMesh = GetChildValue(MemoryPerformanceStatsItem, "CoreMemory#dynamic/mesh")
	end
	return Data
end

function Module.getLuaHeapOnly()
	local Success, Result = pcall(gcinfo)
	
	return {
		luaHeapMb = if Success and Result then string.format("%.2f", Result / 1024) else "-1"
	}
end

local NewResult = nil

return function(Context, MemoryScope)
	-- upvalues: FFlagEnableCorescriptMemoryTrackerModule (copy), NewResult (ref), Module (copy)
	if not FFlagEnableCorescriptMemoryTrackerModule then
		return nil
	end
	if not NewResult then
		NewResult = Module.new(Context, MemoryScope)
	end
	return NewResult
end