-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local RunService = game:GetService("RunService")
local VoiceDebugTabMinEngineVersion = game:DefineFastInt("VoiceDebugTabMinEngineVersion", 0)

return {
	isEngineVersionAtLeast = function(Text: string, A: number): boolean
		if A <= 0 then
			return true
		else
			local Number: number? = tonumber(string.match(Text, "%.(%d+)%."))
			
			return Number ~= nil and A <= Number
		end
	end,
	get = function(): boolean
		-- upvalues: RunService (copy), VoiceDebugTabMinEngineVersion (copy)
		local RobloxVersion: string = RunService:GetRobloxVersion()
		
		if VoiceDebugTabMinEngineVersion <= 0 then
			return true
		else
			local Number: number? = tonumber(string.match(RobloxVersion, "%.(%d+)%."))
			
			return Number ~= nil and VoiceDebugTabMinEngineVersion <= Number
		end
	end
}