-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.3ms ]]

local Chat = game:GetService("Chat")
local Players = game:GetService("Players")
local UtilModule = require(script.Parent:WaitForChild("Util"))
local ChatLocalizationModule = nil
pcall(function()
	-- upvalues: ChatLocalizationModule (ref), Chat (copy)
	ChatLocalizationModule = require(Chat.ClientChatModules.ChatLocalization)
end)

if ChatLocalizationModule == nil then
	ChatLocalizationModule = {
		Get = function(_, _, p1)
			return p1
		end
	}
end
local LocalPlayer = Players.LocalPlayer
local Set = {
	wave = true,
	point = true,
	dance = true,
	dance2 = true,
	dance3 = true,
	laugh = true,
	cheer = true
}
local Map = {
	["InGame.Chat.Response.EmotesNotSupported"] = "You can't use Emotes here.",
	["InGame.Chat.Response.EmotesWrongAvatarType"] = "Only R15 avatars can use Emotes.",
	["InGame.Chat.ErrorMessageSwitchToR15"] = "Switch to your R15 avatar to play Emote.",
	["InGame.Chat.Response.EmoteNotAvailable"] = "You can't use that Emote.",
	["InGame.Chat.Response.EmotesTemporarilyUnavailable"] = "You can't use Emotes right now.",
	["InGame.Chat.ErrorMessageAnimationPlaying"] = "You cannot play Emotes during this action."
}
local _Color3 = Color3.fromRGB(245, 50, 50)

local function getEmoteName(Text: string) --[[ Line: 48 | Recovered 1 call inlined by the compiler ]]
	return if string.sub(Text, 1, 3) == "/e " then string.sub(Text, 4) elseif string.sub(Text, 1, 7) == "/emote " then string.sub(Text, 8) else nil
end

local function sendErrorMessage(CurrentChannel, Str) --[[ Line: 58 | Recovered 9 calls inlined by the compiler ]]
	-- upvalues: ChatLocalizationModule (ref), Map (copy), _Color3 (copy), UtilModule (copy)
	UtilModule:SendSystemMessageToSelf(ChatLocalizationModule:Get(Str, Map[Str]), CurrentChannel, { ChatColor = _Color3 })
end

return {
	[UtilModule.KEY_COMMAND_PROCESSOR_TYPE] = UtilModule.COMPLETED_MESSAGE_PROCESSOR,
	[UtilModule.KEY_PROCESSOR_FUNCTION] = function(p1: string, p2, _): boolean
		-- upvalues: Set (copy), LocalPlayer (copy), ChatLocalizationModule (ref), Map (copy), _Color3 (copy), UtilModule (copy), sendErrorMessage (copy), getEmoteName (copy)
		local EmoteName = getEmoteName(p1)
		
		if not EmoteName then
			return false
		end
		if Set[EmoteName] then
			return true
		end
		local CurrentChannel = p2:GetCurrentChannel()
		
		if not CurrentChannel then
			return true
		end
		local Character = LocalPlayer.Character
		
		if not Character then
			sendErrorMessage(CurrentChannel, "InGame.Chat.Response.EmotesTemporarilyUnavailable")
			
			return true
		end
		local Animate = Character:FindFirstChild("Animate")
		
		if not Animate then
			sendErrorMessage(CurrentChannel, "InGame.Chat.Response.EmotesNotSupported")
			
			return true
		end
		if not Animate:FindFirstChild("PlayEmote") then
			sendErrorMessage(CurrentChannel, "InGame.Chat.Response.EmotesNotSupported")
			
			return true
		end
		local Humanoid = Character:FindFirstChildOfClass("Humanoid")
		
		if not Humanoid then
			sendErrorMessage(CurrentChannel, "InGame.Chat.Response.EmotesTemporarilyUnavailable")
			
			return true
		end
		if Humanoid.RigType ~= Enum.HumanoidRigType.R15 then
			sendErrorMessage(CurrentChannel, "InGame.Chat.Response.EmotesWrongAvatarType")
			
			return true
		end
		local HumanoidDescription = Humanoid:FindFirstChildOfClass("HumanoidDescription")
		
		if not HumanoidDescription then
			sendErrorMessage(CurrentChannel, "InGame.Chat.Response.EmotesTemporarilyUnavailable")
			
			return true
		end
		local T = {}
		
		for i, _ in pairs((HumanoidDescription:GetEmotes())) do
			T[string.lower(i)] = i
		end
		local Number: number? = tonumber(EmoteName)
		
		if Number then
			for _, EquippedEmote in pairs((HumanoidDescription:GetEquippedEmotes())) do
				if EquippedEmote.Slot == Number then
					EmoteName = EquippedEmote.Name
				end
			end
		end
		local EmoteName1 = T[string.lower(EmoteName)]
		
		if EmoteName1 then
			spawn(function()
				-- upvalues: Humanoid (copy), EmoteName1 (ref), CurrentChannel (copy), ChatLocalizationModule (upval), Map (upval), _Color3 (upval), UtilModule (upval), sendErrorMessage (upval)
				local Success, Result = pcall(function()
					-- upvalues: Humanoid (upval), EmoteName1 (upval)
					return Humanoid:PlayEmote(EmoteName1)
				end)
				
				if not Success then
					sendErrorMessage(CurrentChannel, "InGame.Chat.Response.EmotesNotSupported")
					
					return
				end
				if not Result then
					sendErrorMessage(CurrentChannel, "InGame.Chat.Response.EmotesTemporarilyUnavailable")
				end
			end)
			
			return true
		else
			sendErrorMessage(CurrentChannel, "InGame.Chat.Response.EmoteNotAvailable")
			
			return true
		end
	end
}