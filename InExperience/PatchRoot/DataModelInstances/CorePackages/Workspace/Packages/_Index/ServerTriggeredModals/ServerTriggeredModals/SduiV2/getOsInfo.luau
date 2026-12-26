-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local SystemInfoProtocol = require(script:FindFirstAncestor("ServerTriggeredModals").Parent.SystemInfoProtocol).SystemInfoProtocol
local Map = {
	[Enum.Platform.IOS] = "iOS",
	[Enum.Platform.Android] = "Android"
}

return function()
	-- upvalues: Map (copy), SystemInfoProtocol (copy)
	local Entry = Map[game:GetService("UserInputService"):GetPlatform()]
	
	if Entry == nil then
		return nil
	end
	local Success, Result = pcall(function()
		-- upvalues: SystemInfoProtocol (upval)
		return SystemInfoProtocol.default:getSystemInfo({ SystemInfoProtocol.InfoNames.SYSTEM_VERSION })
	end)
	
	if Success and typeof(Result) == "table" then
		local SystemVersion: string = Result.systemVersion
		local Match = if typeof(SystemVersion) == "string" then string.match(SystemVersion, "^%s*(%d+)") else nil
		
		return if Match == nil then nil else { osName = Entry, osMajorVersion = Match }
	else
		return nil
	end
end