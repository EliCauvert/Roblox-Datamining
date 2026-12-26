-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("DiscoveryUtils").Parent
local SystemInfoProtocol = require(Parent.SystemInfoProtocol).SystemInfoProtocol
local ArgCheckModule = require(Parent.ArgCheck)
local Map = {
	[SystemInfoProtocol.InfoNames.MANUFACTURER] = "deviceManufacturer",
	[SystemInfoProtocol.InfoNames.BASE_OS] = "operatingSystemVersion",
	[SystemInfoProtocol.InfoNames.IS_64BIT] = "if64Bit",
	[SystemInfoProtocol.InfoNames.CPU_CORE_COUNT] = "cpuCores"
}

return function(p1, p2)
	-- upvalues: SystemInfoProtocol (copy), Map (copy), ArgCheckModule (copy)
	local AllInfoNames = if p2 then p2 else SystemInfoProtocol.ALL_INFO_NAMES
	local Success, Result = pcall(function()
		-- upvalues: SystemInfoProtocol (upval), AllInfoNames (copy)
		return SystemInfoProtocol.default:getSystemInfo(AllInfoNames)
	end)
	
	if Success and typeof(Result) == "table" then
		for i, Value in pairs(Result) do
			local Entry = Map[i] or i
			ArgCheckModule.assert(p1[Entry] == nil, "Field '" .. tostring(Entry) .. "' already exists in argument table!  Will be overwritten.")
			p1[Entry] = Value
		end
	end
end