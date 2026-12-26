-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ReactLowEndMemoryCutoff = game:DefineFastInt("ReactLowEndMemoryCutoff", 3500)
local ReactHighEndMemoryCutoff = game:DefineFastInt("ReactHighEndMemoryCutoff", 7500)
local SystemInfoProtocol = require(script:FindFirstAncestor("Devices").Parent.SystemInfoProtocol).SystemInfoProtocol

return {
	GetDeviceMemoryTier = function()
		-- upvalues: SystemInfoProtocol (copy), ReactLowEndMemoryCutoff (copy), ReactHighEndMemoryCutoff (copy)
		local Success, Result = pcall(function()
			-- upvalues: SystemInfoProtocol (upval)
			return SystemInfoProtocol.default:getSystemInfo({ SystemInfoProtocol.InfoNames.MAX_MEMORY })
		end)
		
		if Success and typeof(Result) == "table" then
			local Number: number? = tonumber(Result[SystemInfoProtocol.InfoNames.MAX_MEMORY])
			
			return if Number then if Number <= ReactLowEndMemoryCutoff then "LowEnd" elseif ReactHighEndMemoryCutoff <= Number then "HighEnd" else "MidTier" else nil
		else
			return nil
		end
	end
}