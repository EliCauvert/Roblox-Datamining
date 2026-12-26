-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Parent = script:FindFirstAncestor("ExpChat").Parent
local TelemetryService = game:GetService("TelemetryService")
local FriendsChatTabNameModule = require(Parent.FriendsChat.FriendsChatTabName)
local Config = {
	eventName = "ExpChatStickyTabStarted",
	description = "The sticky tab observer started, once per join. customFields: tab (the saved tab's category, or none), has_restorable_tab.",
	links = "",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 2026, 11, 12 }
}
local Config1 = {
	eventName = "ExpChatStickyTabRestored",
	description = "The pending sticky tab was resolved. customFields: tab, outcome (switched/already_on_tab/other_tab_pinned/too_late/developer_default/tab_removed).",
	links = "",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 2026, 11, 12 }
}

local function logCounter(Config, CustomFields) --[[ Line: 59 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: TelemetryService (copy)
	TelemetryService:LogCounter(Config, { customFields = CustomFields }, 1)
end

return {
	getTabCategory = function(Text: string): string
		-- upvalues: FriendsChatTabNameModule (copy)
		return if Text == "RBXGeneral" then "general" elseif Text == "RBXGlobal" then "global" elseif Text == FriendsChatTabNameModule then "friends" elseif string.sub(Text, 1, 7) == "RBXTeam" then "team" elseif string.sub(Text, 1, 11) == "RBXWhisper:" then "whisper" elseif string.sub(Text, 1, 3) == "RBX" then "other" else "developer"
	end,
	reportStarted = function(Text: string, p1)
		-- upvalues: Config (copy), FriendsChatTabNameModule (copy), TelemetryService (copy), logCounter (copy)
		logCounter(Config, {
			tab = if Text then if Text == "RBXGeneral" then "general" elseif Text == "RBXGlobal" then "global" elseif Text == FriendsChatTabNameModule then "friends" elseif string.sub(Text, 1, 7) == "RBXTeam" then "team" elseif string.sub(Text, 1, 11) == "RBXWhisper:" then "whisper" elseif string.sub(Text, 1, 3) == "RBX" then "other" else "developer" else "none",
			has_restorable_tab = tostring(p1)
		})
	end,
	reportRestored = function(Text: string, Outcome)
		-- upvalues: Config1 (copy), FriendsChatTabNameModule (copy), TelemetryService (copy), logCounter (copy)
		logCounter(Config1, {
			tab = if Text == "RBXGeneral" then "general" elseif Text == "RBXGlobal" then "global" elseif Text == FriendsChatTabNameModule then "friends" elseif string.sub(Text, 1, 7) == "RBXTeam" then "team" elseif string.sub(Text, 1, 11) == "RBXWhisper:" then "whisper" elseif string.sub(Text, 1, 3) == "RBX" then "other" else "developer",
			outcome = Outcome
		})
	end
}