-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local AddSystemInfoToArgsFunction = require(script:FindFirstAncestor("Home").Parent.DiscoveryUtils).AddSystemInfoToArgs
local Config = {
	cpuCores = "cpucore",
	deviceManufacturer = "manufacturer",
	if64Bit = "if_64bit",
	maxMemory = "deviceram",
	systemVersion = "osversion",
	networkType = "networktype",
	cpuMake = "cpu_make",
	cpuSpeed = "cpu_speed",
	GPU = "gpu_adapter",
	availRAM = "avail_ram"
}

return function()
	-- upvalues: AddSystemInfoToArgsFunction (copy), Config (copy)
	local T = {}
	AddSystemInfoToArgsFunction(T)
	local T1 = {}
	
	for i, Value in Config do
		local Entry = T[i]
		
		if Entry ~= nil and Entry ~= "" then
			T1[Value] = tostring(Entry)
		end
	end
	local MaxResolution: string = T.maxResolution
	
	if typeof(MaxResolution) == "string" then
		local Match, Match2 = string.match(MaxResolution, "^(%d+)x(%d+)$")
		
		if Match and Match2 then
			T1.screenwidth = Match
			T1.screenheight = Match2
		end
	end
	return T1
end