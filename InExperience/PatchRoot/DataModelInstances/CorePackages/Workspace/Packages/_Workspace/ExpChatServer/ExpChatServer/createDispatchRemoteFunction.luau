-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local TextChatService = game:GetService("TextChatService")
local Parent = script:FindFirstAncestor("ExpChatServer").Parent
local List = require(Parent.llama).List
local ExpChatSharedModule = require(Parent.ExpChatShared)
local MarkTextChannelAsDefaultFunction = ExpChatSharedModule.markTextChannelAsDefault
local FFlagExpChatWhisperSetDirectChatRequester = require(Parent.SharedFlags).FFlagExpChatWhisperSetDirectChatRequester
local NewResult = ExpChatSharedModule.Logger:new("ExpChat/" .. script.Name)

local function canUsersTalkToEachOther(UserId, Number) --[[ Line: 14 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: TextChatService (copy), NewResult (copy)
	if UserId == Number then
		return false
	else
		local Success, Result = pcall(function()
			-- upvalues: TextChatService (upval), UserId (copy), Number (copy)
			return TextChatService:CanUsersWhisperAsync(UserId, Number)
		end)
		local Result1 = Success and Result
		NewResult:debug("CanUsersChat: {}", (tostring(Result1)))
		
		return Result1
	end
end

local function whisperChannelAlreadyExists(p1, p2)
	-- upvalues: TextChatService (copy)
	return (TextChatService:FindFirstChild("TextChannels") or TextChatService):FindFirstChild((string.format("RBXWhisper:%d_%d", p1 < p2 and p1 or p2, p2 < p1 and p1 or p2)))
end

local function createWhisperChannel(Player, UserId, Number)
	-- upvalues: TextChatService (copy), MarkTextChannelAsDefaultFunction (copy), FFlagExpChatWhisperSetDirectChatRequester (copy), List (copy)
	local TextChannels = TextChatService:FindFirstChild("TextChannels") or TextChatService
	local TextChannel = Instance.new("TextChannel")
	TextChannel.Name = string.format("RBXWhisper:%d_%d", UserId < Number and UserId or Number, Number < UserId and UserId or Number)
	MarkTextChannelAsDefaultFunction(TextChannel)
	TextChannel.Parent = TextChannels
	
	if FFlagExpChatWhisperSetDirectChatRequester then
		TextChannel:SetDirectChatRequester(Player)
	else
		TextChannel:AddUserAsync(UserId)
	end
	TextChannel:AddUserAsync(Number)
	TextChannel.ChildRemoved:Connect(function(_)
		-- upvalues: List (upval), TextChannel (copy)
		if List.count(TextChannel:GetChildren(), function(TextSource)
			return TextSource:IsA("TextSource")
		end) < 2 then
			TextChannel:Destroy()
		end
	end)
	
	return TextChannel
end

local function createInstance(Str, Name, Parent) --[[ Line: 69 | Recovered 2 calls inlined by the compiler ]]
	local NewInstance = Instance.new(Str)
	NewInstance.Name = Name
	NewInstance.Parent = Parent
	
	return NewInstance
end

return function()
	-- upvalues: RobloxReplicatedStorage (copy), NewResult (copy), TextChatService (copy), createWhisperChannel (copy), createInstance (copy), canUsersTalkToEachOther (copy)
	local ExperienceChat = RobloxReplicatedStorage:FindFirstChild("ExperienceChat")
	
	if not ExperienceChat then
		ExperienceChat = createInstance("Folder", "ExperienceChat", RobloxReplicatedStorage)
	end
	local WhisperChat = ExperienceChat:FindFirstChild("WhisperChat")
	
	if not WhisperChat then
		WhisperChat = createInstance("RemoteFunction", "WhisperChat", ExperienceChat)
	end
	if WhisperChat:IsA("RemoteFunction") then
		function WhisperChat.OnServerInvoke(Player, p1)
			-- upvalues: NewResult (upval), TextChatService (upval), createWhisperChannel (upval), canUsersTalkToEachOther (upval)
			NewResult:trace("WhisperChat remote invoked with: {}", (tostring(p1)))
			local Number: number? = tonumber(p1)
			local UserId = Player.UserId
			
			if Number then
				local Child = (TextChatService:FindFirstChild("TextChannels") or TextChatService):FindFirstChild((string.format("RBXWhisper:%d_%d", UserId < Number and UserId or Number, Number < UserId and UserId or Number)))
				
				if Child then
					NewResult:trace("Whisper TextChannel already exists")
					
					return Child
				end
				local CanUsersTalkToEachOther: boolean = canUsersTalkToEachOther(UserId, Number)
				if CanUsersTalkToEachOther then
					NewResult:trace("Creating whisper TextChannel")
					
					return (createWhisperChannel(Player, UserId, Number))
				end
			end
			return nil
		end
	end
	return WhisperChat
end