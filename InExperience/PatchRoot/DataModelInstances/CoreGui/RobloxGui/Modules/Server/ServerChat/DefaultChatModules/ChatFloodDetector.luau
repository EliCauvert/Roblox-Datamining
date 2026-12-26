-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local ChatConstantsModule = require(game:GetService("Chat"):WaitForChild("ClientChatModules"):WaitForChild("ChatConstants"))
local Enabled = false
local Success, Result = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserAddChatThrottlingToAllChannels")
end)

if Success then
	Enabled = Result
end
local Inverted = not Enabled
local T = {}
local T1 = {}
local ChatLocalizationModule = nil
pcall(function()
	-- upvalues: ChatLocalizationModule (ref)
	ChatLocalizationModule = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

if ChatLocalizationModule == nil then
	ChatLocalizationModule = {}
end
if not ChatLocalizationModule.FormatMessageToSend or not ChatLocalizationModule.LocalizeFormattedMessage then
	function ChatLocalizationModule:FormatMessageToSend(_, Formatted)
		return Formatted
	end
end
local function EnterTimeIntoLog(List) --[[ Line: 40 | Recovered 1 call inlined by the compiler ]]
	table.insert(List, tick() + 15)
end

return function(p1)
	-- upvalues: T1 (copy), T (copy), Inverted (ref), ChatLocalizationModule (ref), ChatConstantsModule (copy), EnterTimeIntoLog (copy)
	p1:RegisterProcessCommandsFunction("flood_detection", function(Key, _, p2): boolean
		-- upvalues: T1 (upval), p1 (copy), T (upval), Inverted (upval), ChatLocalizationModule (upval), EnterTimeIntoLog (upval)
		if T1[Key] then
			return false
		end
		local Speaker = p1:GetSpeaker(Key)
		
		if not Speaker then
			return false
		end
		if not Speaker:GetPlayer() then
			return false
		end
		if not T[Key] then
			T[Key] = {}
		end
		local Entry = nil
		if Inverted then
			if not T[Key][p2] then
				T[Key][p2] = {}
			end
			Entry = T[Key][p2]
		else
			Entry = T[Key]
		end
		local CurrentTime = tick()
		while #Entry > 0 and Entry[1] < CurrentTime do
			table.remove(Entry, 1)
		end
		if #Entry < 7 then
			EnterTimeIntoLog(Entry)
			
			return false
		else
			local CeiledCurrentTime = math.ceil(Entry[1] - CurrentTime)
			Speaker:SendSystemMessage(ChatLocalizationModule:FormatMessageToSend("GameChat_ChatFloodDetector_MessageDisplaySeconds", string.format("You must wait %d %s before sending another message!", CeiledCurrentTime, if CeiledCurrentTime > 1 then "seconds" else "second"), "RBX_NUMBER", (tostring(CeiledCurrentTime))), p2)
			
			return true
		end
	end, ChatConstantsModule.LowPriority)
	p1.SpeakerRemoved:connect(function(Key)
		-- upvalues: T (upval)
		T[Key] = nil
	end)
end