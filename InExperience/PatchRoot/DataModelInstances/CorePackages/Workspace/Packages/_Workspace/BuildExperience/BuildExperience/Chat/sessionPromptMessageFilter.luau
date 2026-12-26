-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Patterns = { "<system_reminder>.-</system_reminder>" }

return {
	shouldOptimisticallyDisplay = function(Text: string): boolean
		-- upvalues: Patterns (copy)
		for _, Pattern in Patterns do
			if string.find(Text, Pattern) ~= nil then
				return false
			end
		end
		return true
	end
}