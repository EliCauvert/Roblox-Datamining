local Parent = script:FindFirstAncestor("SduiVideoPlayback").Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Config = {}
local Flag = false
local Count = 0

local function systemInfo()
	-- upvalues: Count (ref), Flag (ref), Config (ref)
	Count += 1
	
	if Flag then
		error("no system info")
	end
	return Config
end

local ShouldAutoplayVideoModule = require(script.Parent.shouldAutoplayVideo)
local Callback = FakeRuntimeHostsModule(AfterEach)
BeforeEachFunction(function()
	-- upvalues: Config (ref), Flag (ref), Count (ref)
	Config = {
		manufacturer = "Samsung",
		deviceName = "SM-A105",
		maxMemory = "2048",
		availRAM = "900"
	}
	Flag = false
	Count = 0
end)

local function _(Callback1: (any) -> ())
	-- upvalues: DefaultHostFlagsModule (copy), Callback (copy), systemInfo (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoManufacturerDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoDeviceDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoMaxMemoryDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoAvailableRamDeny = false
	Callback1(DefaultHostFlagsModuleResult)
	
	return Callback({
		flags = DefaultHostFlagsModuleResult,
		systemInfo = systemInfo
	})
end

local Count1 = 0
BeforeEachFunction(function()
	-- upvalues: Count1 (ref)
	Count1 = 0
end)

local _ = function()
	-- upvalues: ShouldAutoplayVideoModule (copy), Count1 (ref)
	local t = {}
	
	return ShouldAutoplayVideoModule(function(p1)
		-- upvalues: Count1 (upval), t (ref)
		Count1 += 1
		t = p1
	end), t
end

ItFunction("runs no rule and reads nothing while every flag is off", function()
	-- upvalues: DefaultHostFlagsModule (copy), Callback (copy), systemInfo (copy), ShouldAutoplayVideoModule (copy), Count1 (ref), ExpectFunction (copy), Count (ref)
	local function _(p1)
		p1.FStringLuaAppGameTileVideoManufacturerPipeDenyList = "Samsung"
		p1.FIntLuaAppGameTileVideoMaxMemoryThresholdMb = 99999
	end
	
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoManufacturerDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoDeviceDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoMaxMemoryDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoAvailableRamDeny = false
	DefaultHostFlagsModuleResult.FStringLuaAppGameTileVideoManufacturerPipeDenyList = "Samsung"
	DefaultHostFlagsModuleResult.FIntLuaAppGameTileVideoMaxMemoryThresholdMb = 99999
	local t = Callback({
		flags = DefaultHostFlagsModuleResult,
		systemInfo = systemInfo
	})
	t = {}
	local t1 = t
	ExpectFunction((ShouldAutoplayVideoModule(function(p1)
		-- upvalues: Count1 (upval), t (ref)
		Count1 += 1
		t = p1
	end))).toBe(true)
	ExpectFunction(t1.isBlockedByManufacturer).toBeNil()
	ExpectFunction(t1.isBlockedByMaxMemory).toBeNil()
	ExpectFunction(Count).toBe(0)
	ExpectFunction(Count1).toBe(1)
end)
ItFunction("denies a listed manufacturer and device ignoring case, and allows an unlisted one", function()
	-- upvalues: DefaultHostFlagsModule (copy), Callback (copy), systemInfo (copy), ShouldAutoplayVideoModule (copy), Count1 (ref), ExpectFunction (copy)
	local function _(p1)
		p1.FFlagLuaAppGameTileVideoManufacturerDeny = true
		p1.FStringLuaAppGameTileVideoManufacturerPipeDenyList = "Huawei|SAMSUNG"
	end
	
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoManufacturerDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoDeviceDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoMaxMemoryDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoAvailableRamDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoManufacturerDeny = true
	DefaultHostFlagsModuleResult.FStringLuaAppGameTileVideoManufacturerPipeDenyList = "Huawei|SAMSUNG"
	local t = Callback({
		flags = DefaultHostFlagsModuleResult,
		systemInfo = systemInfo
	})
	t = {}
	local t1 = t
	ExpectFunction((ShouldAutoplayVideoModule(function(p1)
		-- upvalues: Count1 (upval), t (ref)
		Count1 += 1
		t = p1
	end))).toBe(false)
	ExpectFunction(t1.isBlockedByManufacturer).toBe(true)
	ExpectFunction(t1.isBlockedByDevice).toBeNil()
	
	local _ = function(p1)
		p1.FFlagLuaAppGameTileVideoDeviceDeny = true
		p1.FStringLuaAppGameTileVideoDevicePipeDenyList = "sm-a105|other"
	end
	
	local DefaultHostFlagsModuleResult1 = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult1.FFlagLuaAppGameTileVideoManufacturerDeny = false
	DefaultHostFlagsModuleResult1.FFlagLuaAppGameTileVideoDeviceDeny = false
	DefaultHostFlagsModuleResult1.FFlagLuaAppGameTileVideoMaxMemoryDeny = false
	DefaultHostFlagsModuleResult1.FFlagLuaAppGameTileVideoAvailableRamDeny = false
	DefaultHostFlagsModuleResult1.FFlagLuaAppGameTileVideoDeviceDeny = true
	DefaultHostFlagsModuleResult1.FStringLuaAppGameTileVideoDevicePipeDenyList = "sm-a105|other"
	local t2 = Callback({
		flags = DefaultHostFlagsModuleResult1,
		systemInfo = systemInfo
	})
	t2 = {}
	local t3 = t2
	ExpectFunction((ShouldAutoplayVideoModule(function(p1)
		-- upvalues: Count1 (upval), t2 (ref)
		Count1 += 1
		t2 = p1
	end))).toBe(false)
	ExpectFunction(t3.isBlockedByDevice).toBe(true)
	
	local _ = function(p1)
		p1.FFlagLuaAppGameTileVideoDeviceDeny = true
		p1.FStringLuaAppGameTileVideoDevicePipeDenyList = "sm-a10"
	end
	
	local DefaultHostFlagsModuleResult2 = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult2.FFlagLuaAppGameTileVideoManufacturerDeny = false
	DefaultHostFlagsModuleResult2.FFlagLuaAppGameTileVideoDeviceDeny = false
	DefaultHostFlagsModuleResult2.FFlagLuaAppGameTileVideoMaxMemoryDeny = false
	DefaultHostFlagsModuleResult2.FFlagLuaAppGameTileVideoAvailableRamDeny = false
	DefaultHostFlagsModuleResult2.FFlagLuaAppGameTileVideoDeviceDeny = true
	DefaultHostFlagsModuleResult2.FStringLuaAppGameTileVideoDevicePipeDenyList = "sm-a10"
	local t4 = Callback({
		flags = DefaultHostFlagsModuleResult2,
		systemInfo = systemInfo
	})
	t4 = {}
	local t5 = t4
	ExpectFunction((ShouldAutoplayVideoModule(function(p1)
		-- upvalues: Count1 (upval), t4 (ref)
		Count1 += 1
		t4 = p1
	end))).toBe(true)
	ExpectFunction(t5.isBlockedByDevice).toBe(false)
end)
ItFunction("denies a max memory under its threshold and reads the system info once", function()
	-- upvalues: DefaultHostFlagsModule (copy), Callback (copy), systemInfo (copy), ShouldAutoplayVideoModule (copy), Count1 (ref), ExpectFunction (copy), Count (ref)
	local function _(p1)
		p1.FFlagLuaAppGameTileVideoMaxMemoryDeny = true
		p1.FIntLuaAppGameTileVideoMaxMemoryThresholdMb = 3000
	end
	
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoManufacturerDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoDeviceDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoMaxMemoryDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoAvailableRamDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoMaxMemoryDeny = true
	DefaultHostFlagsModuleResult.FIntLuaAppGameTileVideoMaxMemoryThresholdMb = 3000
	local t = Callback({
		flags = DefaultHostFlagsModuleResult,
		systemInfo = systemInfo
	})
	t = {}
	local t1 = t
	ExpectFunction((ShouldAutoplayVideoModule(function(p1)
		-- upvalues: Count1 (upval), t (ref)
		Count1 += 1
		t = p1
	end))).toBe(false)
	ExpectFunction(t1.isBlockedByMaxMemory).toBe(true)
	local t2 = {}
	local _ = ShouldAutoplayVideoModule(function(p1)
		-- upvalues: Count1 (upval), t2 (ref)
		Count1 += 1
		t2 = p1
	end)
	ExpectFunction(Count).toBe(1)
	
	local _ = function(p1)
		p1.FFlagLuaAppGameTileVideoMaxMemoryDeny = true
		p1.FIntLuaAppGameTileVideoMaxMemoryThresholdMb = 2048
	end
	
	local DefaultHostFlagsModuleResult1 = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult1.FFlagLuaAppGameTileVideoManufacturerDeny = false
	DefaultHostFlagsModuleResult1.FFlagLuaAppGameTileVideoDeviceDeny = false
	DefaultHostFlagsModuleResult1.FFlagLuaAppGameTileVideoMaxMemoryDeny = false
	DefaultHostFlagsModuleResult1.FFlagLuaAppGameTileVideoAvailableRamDeny = false
	DefaultHostFlagsModuleResult1.FFlagLuaAppGameTileVideoMaxMemoryDeny = true
	DefaultHostFlagsModuleResult1.FIntLuaAppGameTileVideoMaxMemoryThresholdMb = 2048
	local t3 = Callback({
		flags = DefaultHostFlagsModuleResult1,
		systemInfo = systemInfo
	})
	t3 = {}
	local t4 = t3
	ExpectFunction((ShouldAutoplayVideoModule(function(p1)
		-- upvalues: Count1 (upval), t3 (ref)
		Count1 += 1
		t3 = p1
	end))).toBe(true)
	ExpectFunction(t4.isBlockedByMaxMemory).toBe(false)
end)
ItFunction("reads the available memory at each call", function()
	-- upvalues: DefaultHostFlagsModule (copy), Callback (copy), systemInfo (copy), ShouldAutoplayVideoModule (copy), Count1 (ref), ExpectFunction (copy), Config (ref)
	local function _(p1)
		p1.FFlagLuaAppGameTileVideoAvailableRamDeny = true
		p1.FIntLuaAppGameTileVideoAvailableRamThresholdMb = 1000
	end
	
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoManufacturerDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoDeviceDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoMaxMemoryDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoAvailableRamDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoAvailableRamDeny = true
	DefaultHostFlagsModuleResult.FIntLuaAppGameTileVideoAvailableRamThresholdMb = 1000
	local t = Callback({
		flags = DefaultHostFlagsModuleResult,
		systemInfo = systemInfo
	})
	t = {}
	local t1 = t
	ExpectFunction((ShouldAutoplayVideoModule(function(p1)
		-- upvalues: Count1 (upval), t (ref)
		Count1 += 1
		t = p1
	end))).toBe(false)
	ExpectFunction(t1.isBlockedByAvailableRam).toBe(true)
	ExpectFunction(t1.availableRam).toBe(900)
	Config = { availRAM = "1500" }
	local t2 = {}
	local t3 = t2
	ExpectFunction((ShouldAutoplayVideoModule(function(p1)
		-- upvalues: Count1 (upval), t2 (ref)
		Count1 += 1
		t2 = p1
	end))).toBe(true)
	ExpectFunction(t3.isBlockedByAvailableRam).toBe(false)
	ExpectFunction(t3.availableRam).toBe(1500)
end)
ItFunction("reports unreadable system info and allows the device", function()
	-- upvalues: DefaultHostFlagsModule (copy), Callback (copy), systemInfo (copy), Flag (ref), ShouldAutoplayVideoModule (copy), Count1 (ref), ExpectFunction (copy)
	local function _(p1)
		p1.FFlagLuaAppGameTileVideoManufacturerDeny = true
		p1.FStringLuaAppGameTileVideoManufacturerPipeDenyList = "Samsung"
	end
	
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoManufacturerDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoDeviceDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoMaxMemoryDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoAvailableRamDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoManufacturerDeny = true
	DefaultHostFlagsModuleResult.FStringLuaAppGameTileVideoManufacturerPipeDenyList = "Samsung"
	local CallbackResult = Callback({
		flags = DefaultHostFlagsModuleResult,
		systemInfo = systemInfo
	})
	Flag = true
	local t = {}
	local t1 = t
	ExpectFunction((ShouldAutoplayVideoModule(function(p1)
		-- upvalues: Count1 (upval), t (ref)
		Count1 += 1
		t = p1
	end))).toBe(true)
	ExpectFunction(t1.isBlockedByManufacturer).toBe(false)
	ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
end)
ItFunction("reports a system info reply with no values and allows the device", function()
	-- upvalues: DefaultHostFlagsModule (copy), Callback (copy), systemInfo (copy), Config (ref), ShouldAutoplayVideoModule (copy), Count1 (ref), ExpectFunction (copy)
	local function _(p1)
		p1.FFlagLuaAppGameTileVideoMaxMemoryDeny = true
		p1.FIntLuaAppGameTileVideoMaxMemoryThresholdMb = 3000
		p1.FFlagLuaAppGameTileVideoAvailableRamDeny = true
		p1.FIntLuaAppGameTileVideoAvailableRamThresholdMb = 1000
	end
	
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoManufacturerDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoDeviceDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoMaxMemoryDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoAvailableRamDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoMaxMemoryDeny = true
	DefaultHostFlagsModuleResult.FIntLuaAppGameTileVideoMaxMemoryThresholdMb = 3000
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoAvailableRamDeny = true
	DefaultHostFlagsModuleResult.FIntLuaAppGameTileVideoAvailableRamThresholdMb = 1000
	local CallbackResult = Callback({
		flags = DefaultHostFlagsModuleResult,
		systemInfo = systemInfo
	})
	Config = { availRAM = true, maxMemory = { 1 } }
	local t = {}
	local t1 = t
	ExpectFunction((ShouldAutoplayVideoModule(function(p1)
		-- upvalues: Count1 (upval), t (ref)
		Count1 += 1
		t = p1
	end))).toBe(true)
	ExpectFunction(t1.isBlockedByMaxMemory).toBe(false)
	ExpectFunction(t1.isBlockedByAvailableRam).toBe(false)
	ExpectFunction(t1.availableRam).toBeNil()
	ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(0)
end)
ItFunction("reports a system info that is not a table and allows the device", function()
	-- upvalues: DefaultHostFlagsModule (copy), Callback (copy), systemInfo (copy), Config (ref), ShouldAutoplayVideoModule (copy), Count1 (ref), ExpectFunction (copy)
	local function _(p1)
		p1.FFlagLuaAppGameTileVideoManufacturerDeny = true
		p1.FStringLuaAppGameTileVideoManufacturerPipeDenyList = "Samsung"
	end
	
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoManufacturerDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoDeviceDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoMaxMemoryDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoAvailableRamDeny = false
	DefaultHostFlagsModuleResult.FFlagLuaAppGameTileVideoManufacturerDeny = true
	DefaultHostFlagsModuleResult.FStringLuaAppGameTileVideoManufacturerPipeDenyList = "Samsung"
	local CallbackResult = Callback({
		flags = DefaultHostFlagsModuleResult,
		systemInfo = systemInfo
	})
	Config = "unavailable"
	local t = {}
	ExpectFunction((ShouldAutoplayVideoModule(function(p1)
		-- upvalues: Count1 (upval), t (ref)
		Count1 += 1
		t = p1
	end))).toBe(true)
	ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
end)