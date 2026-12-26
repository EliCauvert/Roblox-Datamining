-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.5ms ]]

local ExpChatShared = script:FindFirstAncestor("ExpChatShared")
local Parent = ExpChatShared.Parent
local RoduxModule = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local None = require(Parent.llama).None
local NewResult = require(ExpChatShared.Logger):new("ExpChat/Reducers/" .. script.Name)
local GetFFlagTextChatEnableUniverseChatTabsModule = require(ExpChatShared.Flags.GetFFlagTextChatEnableUniverseChatTabs)
local FFlagExpChatFixBackspaceNilTargetChannelModule = require(ExpChatShared.Flags.FFlagExpChatFixBackspaceNilTargetChannel)
local Actions = ExpChatShared.Actions

local function getTeamTextChannelFromTeam(List, p1)
	local Text = "RBXTeam" .. p1.TeamColor.Name
	
	for i, Value in pairs(List) do
		if i == Text then
			return Value
		end
	end
	return nil
end

return RoduxModule.createReducer({
	targetTextChannel = nil,
	selectedChannelName = nil,
	currentTeam = nil,
	allTextChannels = {}
}, {
	[require(Actions.ClientAppLoaded).name] = function(p2, p3)
		-- upvalues: Dictionary (copy), None (copy)
		return Dictionary.join(p2, { currentTeam = if p3.team == nil then None else p3.team })
	end,
	[require(Actions.TextChannelCreated).name] = function(p2, p3)
		-- upvalues: NewResult (copy), Dictionary (copy)
		NewResult:trace("TextChannelCreated: {}", p3.textChannel.Name)
		
		return Dictionary.join(p2, {
			allTextChannels = Dictionary.join(p2.allTextChannels, { [p3.textChannel.Name] = p3.textChannel })
		})
	end,
	[require(Actions.TextChannelRemoved).name] = function(p2, p3)
		-- upvalues: Dictionary (copy), None (copy)
		local RemoveKeyResult = Dictionary.removeKey(p2.allTextChannels, p3.textChannel.Name)
		
		return Dictionary.join(p2, {
			allTextChannels = RemoveKeyResult,
			targetTextChannel = if p3.textChannel == p2.targetTextChannel then RemoveKeyResult.RBXGeneral or None else p2.targetTextChannel
		})
	end,
	[require(Actions.LocalTextChannelParticipantRemoved).name] = function(p2, p3)
		-- upvalues: Dictionary (copy), None (copy)
		return Dictionary.join(p2, {
			targetTextChannel = if p3.textChannel == p2.targetTextChannel then if p3.textChannel == p2.allTextChannels.RBXGeneral then None else p2.allTextChannels.RBXGeneral or None else p2.targetTextChannel
		})
	end,
	[require(Actions.TargetTextChannelPropertyChanged).name] = function(p2, p3)
		-- upvalues: NewResult (copy), GetFFlagTextChatEnableUniverseChatTabsModule (copy), Dictionary (copy), None (copy)
		NewResult:trace("TargetTextChannelPropertyChanged dispatched")
		
		if p3.textChannel == nil then
			return p2
		elseif GetFFlagTextChatEnableUniverseChatTabsModule() then
			return Dictionary.join(p2, {
				targetTextChannel = p3.textChannel,
				selectedChannelName = p3.textChannel.Name
			})
		else
			return Dictionary.join(p2, {
				targetTextChannel = if p3.textChannel == nil then None else p3.textChannel
			})
		end
	end,
	[require(Actions.TextChatChannelSelected).name] = function(p2, p3)
		-- upvalues: NewResult (copy), Dictionary (copy)
		NewResult:trace("TextChatChannelSelected dispatched: {}", p3.channelName)
		local AllTextChannel = p2.allTextChannels[p3.channelName]
		
		if AllTextChannel == nil then
			return p2
		else
			return Dictionary.join(p2, {
				targetTextChannel = AllTextChannel,
				selectedChannelName = p3.channelName
			})
		end
	end,
	[require(Actions.LocalTeamChanged).name] = function(p2, p3)
		-- upvalues: NewResult (copy), Dictionary (copy), None (copy)
		if p3.team then
			NewResult:trace("LocalTeamChanged dispatched with team: {}", p3.team.Name)
			
			if not p2.targetTextChannel or not string.find(p2.targetTextChannel.Name, "^RBXTeam") then
				return Dictionary.join(p2, { currentTeam = p3.team })
			end
			local Text = "RBXTeam" .. p3.team.TeamColor.Name
			local v1 = nil
			
			for i, AllTextChannel in pairs(p2.allTextChannels) do
				if i == Text then
					v1 = AllTextChannel
					break
				end
			end
			return Dictionary.join(p2, {
				currentTeam = p3.team,
				targetTextChannel = if v1 == nil then p2.allTextChannels.RBXGeneral else v1
			})
		else
			NewResult:trace("LocalTeamChanged dispatched with no team")
			
			if p2.targetTextChannel and string.find(p2.targetTextChannel.Name, "^RBXTeam") then
				return Dictionary.join(p2, {
					currentTeam = None,
					targetTextChannel = p2.allTextChannels.RBXGeneral or p2.targetTextChannel
				})
			else
				return Dictionary.join(p2, { currentTeam = None })
			end
		end
	end,
	[require(Actions.ChatInputBarActivatedTeamMode).name] = function(p4, _)
		-- upvalues: NewResult (copy), Dictionary (copy), None (copy)
		if p4.currentTeam == nil then
			NewResult:trace("ChatInputBarActivatedTeamMode but not on a team")
			
			return p4
		end
		assert(p4.currentTeam, "This should be unreachable")
		local Text = "RBXTeam" .. p4.currentTeam.TeamColor.Name
		local v2 = nil
		
		for i, AllTextChannel in pairs(p4.allTextChannels) do
			if i == Text then
				v2 = AllTextChannel
				break
			end
		end
		NewResult:trace("ChatInputBarActivatedTeamMode - set targetTextChannel to {}", v2 and v2.Name or "nil")
		
		if v2 == nil then
			return p4
		else
			return Dictionary.join(p4, { targetTextChannel = if v2 == nil then None else v2 })
		end
	end,
	[require(Actions.ChatInputBarResetTargetChannel).name] = function(p5, p6)
		-- upvalues: FFlagExpChatFixBackspaceNilTargetChannelModule (copy), Dictionary (copy), None (copy)
		if FFlagExpChatFixBackspaceNilTargetChannelModule and p6.isGlobalTabActive then
			return Dictionary.join(p5, { targetTextChannel = None })
		else
			return Dictionary.join(p5, {
				targetTextChannel = p5.allTextChannels.RBXGeneral or p5.targetTextChannel
			})
		end
	end,
	[require(Actions.ChatInputBarActivatedWhisperMode).name] = function(p5, p6)
		-- upvalues: NewResult (copy), Dictionary (copy)
		NewResult:trace("ChatInputBarActivatedTeamMode - set targetTextChannel to {}", p6.textChannel and p6.textChannel.Name or "nil")
		
		if p6.textChannel == nil then
			return p5
		else
			return Dictionary.join(p5, {
				allTextChannels = Dictionary.join(p5.allTextChannels, { [p6.textChannel.Name] = p6.textChannel }),
				targetTextChannel = p6.textChannel
			})
		end
	end,
	[require(Actions.PlayerRemoved).name] = function(p5, p6)
		-- upvalues: Dictionary (copy)
		local function isRemovedPlayerInWhisperChannel(Text: string): number --[[ Line: 211 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: p6 (copy)
			return string.find(Text, "RBXWhisper:") and string.find(Text, p6.userId)
		end
		
		local TargetTextChannel = p5.targetTextChannel
		
		if TargetTextChannel then
			local Name: string = TargetTextChannel.Name
			
			if isRemovedPlayerInWhisperChannel(Name) then
				TargetTextChannel = p5.allTextChannels.RBXGeneral
			end
		end
		return Dictionary.join(p5, {
			targetTextChannel = TargetTextChannel,
			allTextChannels = Dictionary.filter(p5.allTextChannels, function(_, Str: string): boolean
				-- upvalues: p6 (copy), isRemovedPlayerInWhisperChannel (copy)
				return not isRemovedPlayerInWhisperChannel(Str)
			end)
		})
	end,
	[require(Actions.UniverseChatChannelSelected).name] = function(p5, p6)
		-- upvalues: NewResult (copy), Dictionary (copy), None (copy)
		NewResult:trace("UniverseChatChannelSelected dispatched: {}", p6.channelName)
		
		return Dictionary.join(p5, {
			targetTextChannel = None,
			selectedChannelName = p6.channelName
		})
	end
})