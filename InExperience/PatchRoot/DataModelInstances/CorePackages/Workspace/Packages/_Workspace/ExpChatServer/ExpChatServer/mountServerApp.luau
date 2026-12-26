-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.4ms ]]

local Players = game:GetService("Players")
local Teams = game:GetService("Teams")
local TextChatService = game:GetService("TextChatService")
local ExpChatServer = script:FindFirstAncestor("ExpChatServer")
local Parent = ExpChatServer.Parent
local List = require(Parent.llama).List
local ExpChatSharedModule = require(Parent.ExpChatShared)
local SharedFlagsModule = require(Parent.SharedFlags)
local CreateDispatchRemoteFunctionModule = require(ExpChatServer.createDispatchRemoteFunction)
local CreateStoreModule = require(script.createStore)
local WatchForErrorsFunction = ExpChatSharedModule.watchForErrors
local CountParticipantsInTextChannelFunction = ExpChatSharedModule.countParticipantsInTextChannel
local Actions = ExpChatSharedModule.Actions
local PlayerAddedFunction = Actions.PlayerAdded
local PlayerRemovedFunction = Actions.PlayerRemoved
local Commands = ExpChatSharedModule.Commands
local Config = ExpChatSharedModule.Config
local Analytics = ExpChatSharedModule.Analytics
local NewResult = ExpChatSharedModule.Logger:new("ExpChat/" .. script.Name)
local GetFFlagExpChatAlwaysRunTCSFunction = SharedFlagsModule.getFFlagExpChatAlwaysRunTCS
local FFlagExpChatAddUserAsyncNilCheck = ExpChatSharedModule.Flags.FFlagExpChatAddUserAsyncNilCheck
local MarkTextChannelAsDefaultFunction = ExpChatSharedModule.markTextChannelAsDefault
local ExpChatBackfillTeamChannels = game:DefineFastFlag("ExpChatBackfillTeamChannels", false)
local ExpChatBackfillTeamChannelsParentCheck = game:DefineFastFlag("ExpChatBackfillTeamChannelsParentCheck", false)

local function _(): number
	-- upvalues: List (copy), TextChatService (copy)
	return #List.filter(TextChatService:GetDescendants(), function(TextChannel)
		return TextChannel:IsA("TextChannel")
	end)
end

local _ = function(): number
	-- upvalues: List (copy), TextChatService (copy)
	return #List.filter(TextChatService:GetDescendants(), function(TextChatCommand)
		return TextChatCommand:IsA("TextChatCommand")
	end)
end

return function(p1)
	-- upvalues: NewResult (copy), CreateStoreModule (copy), CreateDispatchRemoteFunctionModule (copy), Analytics (copy), WatchForErrorsFunction (copy), TextChatService (copy), MarkTextChannelAsDefaultFunction (copy), FFlagExpChatAddUserAsyncNilCheck (copy), ExpChatBackfillTeamChannels (copy), ExpChatBackfillTeamChannelsParentCheck (copy), Teams (copy), Config (copy), Players (copy), Commands (copy), List (copy), GetFFlagExpChatAlwaysRunTCSFunction (copy), CountParticipantsInTextChannelFunction (copy), PlayerAddedFunction (copy), PlayerRemovedFunction (copy)
	NewResult:trace("mountServerApp started")
	local StoreModule = CreateStoreModule()
	CreateDispatchRemoteFunctionModule()
	
	if p1 and p1.analytics then
		Analytics.with(p1.analytics)
	end
	WatchForErrorsFunction(game:GetService("ScriptContext"), p1.script, true)
	local List1 = {}
	
	if TextChatService.CreateDefaultTextChannels then
		NewResult:trace("Creating default TextChannels")
		local TextChannels = Instance.new("Folder")
		TextChannels.Name = "TextChannels"
		TextChannels.Parent = TextChatService
		
		local function findChannel(Name)
			-- upvalues: TextChatService (upval)
			for _, TextChannel in pairs(TextChatService:GetDescendants()) do
				if TextChannel:IsA("TextChannel") and TextChannel.Name == Name then
					return TextChannel
				end
			end
			return nil
		end
		
		local function addChannel(Name) --[[ Line: 86 | Recovered 5 calls inlined by the compiler ]]
			-- upvalues: findChannel (copy), MarkTextChannelAsDefaultFunction (upval), TextChannels (copy)
			local Channel = findChannel(Name)
			
			if not Channel then
				Channel = Instance.new("TextChannel")
				Channel.Name = Name
				MarkTextChannelAsDefaultFunction(Channel)
				Channel.Parent = TextChannels
			end
			return Channel
		end
		
		local function findTextSourceFromChannelWithUserId(Object, UserId)
			for _, TextSource in pairs(Object:GetChildren()) do
				if TextSource:IsA("TextSource") and TextSource.UserId == UserId then
					return TextSource
				end
			end
			return nil
		end
		
		local function createTeamChannel(Players)
			-- upvalues: findChannel (copy), MarkTextChannelAsDefaultFunction (upval), TextChannels (copy), NewResult (upval), FFlagExpChatAddUserAsyncNilCheck (upval), findTextSourceFromChannelWithUserId (copy), ExpChatBackfillTeamChannels (upval), ExpChatBackfillTeamChannelsParentCheck (upval), Teams (upval), addChannel (copy)
			local Text = "RBXTeam" .. tostring(Players.TeamColor.Name)
			NewResult:debug("Creating team TextChannel: {}", addChannel(Text).Name)
			Players.PlayerAdded:Connect(function(Player)
				-- upvalues: Players (copy), findChannel (upval), MarkTextChannelAsDefaultFunction (upval), TextChannels (upval), FFlagExpChatAddUserAsyncNilCheck (upval), addChannel (upval)
				local Text = "RBXTeam" .. tostring(Players.TeamColor.Name)
				local AddUserAsyncResult = addChannel(Text):AddUserAsync(Player.UserId)
				
				if not FFlagExpChatAddUserAsyncNilCheck then
					AddUserAsyncResult.CanSend = true
				elseif AddUserAsyncResult ~= nil then
					AddUserAsyncResult.CanSend = true
				end
			end)
			Players.PlayerRemoved:Connect(function(Player)
				-- upvalues: Players (copy), findChannel (upval), MarkTextChannelAsDefaultFunction (upval), TextChannels (upval), findTextSourceFromChannelWithUserId (upval), addChannel (upval)
				local Text = "RBXTeam" .. tostring(Players.TeamColor.Name)
				local TextSourceFromChannelWithUserId = findTextSourceFromChannelWithUserId(addChannel(Text), Player.UserId)
				
				if TextSourceFromChannelWithUserId then
					TextSourceFromChannelWithUserId:Destroy()
				end
			end)
			local IsParentMatch: boolean = ExpChatBackfillTeamChannels
			
			if IsParentMatch and ExpChatBackfillTeamChannelsParentCheck then
				IsParentMatch = Players.Parent == Teams
			end
			if IsParentMatch then
				for _, Player in pairs(Players:GetPlayers()) do
					local Text1 = "RBXTeam" .. tostring(Players.TeamColor.Name)
					local AddUserAsyncResult = addChannel(Text1):AddUserAsync(Player.UserId)
					
					if not FFlagExpChatAddUserAsyncNilCheck then
						AddUserAsyncResult.CanSend = true
					elseif AddUserAsyncResult ~= nil then
						AddUserAsyncResult.CanSend = true
					end
				end
			end
			Players:GetPropertyChangedSignal("TeamColor"):Connect(function()
				-- upvalues: Players (copy), findChannel (upval), MarkTextChannelAsDefaultFunction (upval), TextChannels (upval)
				local Text = "RBXTeam" .. tostring(Players.TeamColor.Name)
				local Channel = findChannel(Text)
				
				if not Channel then
					Channel = Instance.new("TextChannel")
					Channel.Name = Text
					MarkTextChannelAsDefaultFunction(Channel)
					Channel.Parent = TextChannels
				end
				Channel.Name = "RBXTeam" .. tostring(Players.TeamColor.Name)
			end)
		end
		
		for _, Team in pairs(Teams:GetTeams()) do
			if Team:IsA("Team") then
				createTeamChannel(Team)
			end
		end
		Teams.ChildAdded:Connect(function(Child)
			-- upvalues: createTeamChannel (copy)
			if Child:IsA("Team") then
				createTeamChannel(Child)
			end
		end)
		Teams.ChildRemoved:Connect(function(Child)
			-- upvalues: findChannel (copy), NewResult (upval)
			if Child:IsA("Team") then
				local Channel = findChannel("RBXTeam" .. tostring(Child.TeamColor.Name))
				
				if Channel then
					NewResult:debug("Destroying team TextChannel: {}", Channel.Name)
					Channel:Destroy()
				end
			end
		end)
		
		for i, _ in pairs(Config.DefaultChannelNames) do
			NewResult:trace("Creating default channel: {}", i)
			table.insert(List1, addChannel(i))
		end
		local function addPlayerTextSourceToDefaultChannels(Player: Player)
			-- upvalues: List1 (copy), NewResult (upval), FFlagExpChatAddUserAsyncNilCheck (upval)
			for _, Value in ipairs(List1) do
				NewResult:trace("Adding user {} to TextChannel: {}", tostring(Player.UserId), Value.Name)
				local AddUserAsyncResult = Value:AddUserAsync(Player.UserId)
				
				if FFlagExpChatAddUserAsyncNilCheck then
					if AddUserAsyncResult ~= nil and Value.Name == "RBXGeneral" then
						AddUserAsyncResult.CanSend = true
					elseif AddUserAsyncResult ~= nil and Value.Name == "RBXSystem" then
						AddUserAsyncResult.CanSend = false
					end
				else
					if Value.Name == "RBXGeneral" then
						AddUserAsyncResult.CanSend = true
					elseif Value.Name == "RBXSystem" then
						AddUserAsyncResult.CanSend = false
					end
				end
			end
		end
		
		for _, Player in pairs(Players:GetPlayers()) do
			if Player:IsA("Player") then
				addPlayerTextSourceToDefaultChannels(Player)
			end
		end
		Players.PlayerAdded:Connect(addPlayerTextSourceToDefaultChannels)
		Analytics.FireRccAnalyticsWithEventName("DefaultChannelsCreated")
	end
	if TextChatService.CreateDefaultCommands then
		NewResult:trace("Creating default TextChatCommands")
		local TextChatCommands = Instance.new("Folder")
		TextChatCommands.Name = "TextChatCommands"
		TextChatCommands.Parent = TextChatService
		
		for _, EnabledCommand in ipairs(Commands.enabledCommands) do
			local TextChatCommand = Instance.new("TextChatCommand")
			TextChatCommand.Name = EnabledCommand.name
			TextChatCommand.PrimaryAlias = EnabledCommand.alias[1]
			TextChatCommand.SecondaryAlias = EnabledCommand.alias[2] or ""
			TextChatCommand.Parent = TextChatCommands
		end
		Analytics.FireRccAnalyticsWithEventName("DefaultCommandsCreated")
	end
	Analytics.FireRccAnalyticsWithEventName("ExperienceChatLoaded", {
		loadedChannels = #List.filter(TextChatService:GetDescendants(), function(TextChannel)
			return TextChannel:IsA("TextChannel")
		end),
		loadedCommands = #List.filter(TextChatService:GetDescendants(), function(TextChatCommand)
			return TextChatCommand:IsA("TextChatCommand")
		end)
	})
	
	if GetFFlagExpChatAlwaysRunTCSFunction() then
		Analytics.FireRccAnalyticsDeferred("AutomigratedToTCS", { universeId = game.GameId })
	end
	NewResult:debug("Start watching for new channels and commands")
	TextChatService.DescendantAdded:Connect(function(Descendant)
		-- upvalues: Analytics (upval), List (upval), TextChatService (upval), CountParticipantsInTextChannelFunction (upval)
		if Descendant:IsA("TextChannel") then
			Analytics.FireRccAnalyticsWithEventName("ChannelCreated", {
				channelName = Descendant.Name,
				totalChannels = #List.filter(TextChatService:GetDescendants(), function(TextChannel)
					return TextChannel:IsA("TextChannel")
				end)
			})
			
			return
		end
		if Descendant:IsA("TextChatCommand") then
			Analytics.FireRccAnalyticsWithEventName("CommandCreated", { commandName = Descendant.Name })
			
			return
		end
		if Descendant:IsA("TextSource") then
			local Parent = Descendant.Parent
			
			if Parent and Parent:IsA("TextChannel") then
				Analytics.FireRccAnalyticsWithEventName("ChannelJoined", {
					channelName = Parent.Name,
					totalParticipants = CountParticipantsInTextChannelFunction(Parent)
				})
			end
		end
	end)
	TextChatService.DescendantRemoving:Connect(function(Descendant)
		-- upvalues: Analytics (upval), List (upval), TextChatService (upval), CountParticipantsInTextChannelFunction (upval)
		if Descendant:IsA("TextChannel") then
			Analytics.FireRccAnalyticsWithEventName("ChannelRemoved", {
				channelName = Descendant.Name,
				totalChannels = #List.filter(TextChatService:GetDescendants(), function(TextChannel)
					return TextChannel:IsA("TextChannel")
				end) - 1
			})
			
			return
		end
		if Descendant:IsA("TextChatCommand") then
			Analytics.FireRccAnalyticsWithEventName("CommandRemoved", { commandName = Descendant.Name })
			
			return
		end
		if Descendant:IsA("TextSource") then
			local Parent = Descendant.Parent
			
			if Parent and Parent:IsA("TextChannel") then
				Analytics.FireRccAnalyticsWithEventName("ChannelLeft", {
					channelName = Parent.Name,
					totalParticipants = CountParticipantsInTextChannelFunction(Parent)
				})
			end
		end
	end)
	
	for _, Player in pairs(Players:GetPlayers()) do
		StoreModule:dispatch(PlayerAddedFunction(Player.UserId, Player.Name, Player.DisplayName))
	end
	Players.PlayerAdded:Connect(function(Player: Player)
		-- upvalues: StoreModule (copy), PlayerAddedFunction (upval)
		StoreModule:dispatch(PlayerAddedFunction(Player.UserId, Player.Name, Player.DisplayName))
	end)
	Players.PlayerRemoving:Connect(function(Player)
		-- upvalues: StoreModule (copy), PlayerRemovedFunction (upval)
		StoreModule:dispatch(PlayerRemovedFunction(Player.UserId))
	end)
end