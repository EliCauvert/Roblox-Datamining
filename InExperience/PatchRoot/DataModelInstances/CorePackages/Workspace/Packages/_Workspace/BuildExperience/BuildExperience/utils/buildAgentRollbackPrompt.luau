-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local BuildAgentRollbackVersionPrompt = game:DefineFastString("BuildAgentRollbackVersionPrompt", "<system_reminder>The user reverted the game to version {versionNumber}. Call restore_version.")
local BuildAgentRollbackNotePrompt = game:DefineFastString("BuildAgentRollbackNotePrompt", " Add note title {title} and description {description}")

local function fill(Text: string, p1): string
	return (Text:gsub("{(%w+)}", function(p2): string
		-- upvalues: p1 (copy)
		return (tostring(p1[p2]))
	end))
end

return function(VersionNumber, Title, Description): string
	-- upvalues: BuildAgentRollbackVersionPrompt (copy), BuildAgentRollbackNotePrompt (copy)
	local Data = { versionNumber = VersionNumber }
	local W = BuildAgentRollbackVersionPrompt:gsub("{(%w+)}", function(p1): string
		-- upvalues: Data (copy)
		return (tostring(Data[p1]))
	end)
	local W1 = ""
	
	if Title ~= nil and Title ~= "" and Description ~= nil and Description ~= "" then
		local Data1 = { title = Title, description = Description }
		W1 = BuildAgentRollbackNotePrompt:gsub("{(%w+)}", function(p1): string
			-- upvalues: Data1 (copy)
			return (tostring(Data1[p1]))
		end)
	end
	return W .. W1 .. "</system_reminder>"
end