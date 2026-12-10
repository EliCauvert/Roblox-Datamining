local Parent = script:FindFirstAncestor("BuildExperience").Parent
local _ = require(Parent.DataHydration.CreatorAgentChat)
local FFlagBuildExperienceUnreadDotPolish = require(Parent.SharedFlags).FFlagBuildExperienceUnreadDotPolish
local SendBuildExperienceEventModule = require(script.Parent.sendBuildExperienceEvent)
local config = {
	openGame = "OpenGame",
	leaveChat = "LeaveChat",
	launchPlaytest = "LaunchPlaytest"
}
local config1 = {
	timeout = "Timeout",
	transport = "Transport",
	http = "Http",
	rpc_error = "RpcError",
	unknown = "Unknown"
}
local Tbl = {}
local Tbl1 = {}
local Tbl2 = {}

local function _(p1): string
	return (tostring((math.round((os.clock() - p1) * 1000))))
end

local _ = function(Tbl): string?
	if Tbl == nil or #Tbl == 0 then
		return nil
	else
		local Copy = table.clone(Tbl)
		table.sort(Copy)
		
		return table.concat(Copy, ",")
	end
end

local _ = function(p1): string
	return if p1 then "true" else "false"
end

local _ = function(UniverseId, p1)
	return {
		universeId = UniverseId,
		placeId = if p1 == nil then nil else p1.placeId,
		conversationId = if p1 == nil then nil else p1.conversationId
	}
end

local _ = function(p1, p2)
	return if p2 == nil then p1 elseif p1 == nil then p2 else {
		placeId = p2.placeId or p1.placeId,
		conversationId = p2.conversationId or p1.conversationId
	}
end

local _ = function(Trigger, Kind, p1)
	return {
		trigger = Trigger,
		kind = Kind,
		msSinceShown = if p1 == nil then nil else tostring((math.round((os.clock() - p1.at) * 1000))),
		shownReasons = if p1 == nil then nil else p1.reasons
	}
end

local config2 = {
	summary = "Summary",
	game = "GameList",
	playtest = "PlaytestList"
}

local _ = function(p1)
	return if p1 == nil then nil elseif typeof(p1) == "boolean" then if p1 then "true" else "false" else tostring(p1)
end

return {
	reportUnreadAck = function(p1)
		-- upvalues: FFlagBuildExperienceUnreadDotPolish (copy), config (copy), Tbl2 (copy), SendBuildExperienceEventModule (copy), config1 (copy)
		local Trigger = (if FFlagBuildExperienceUnreadDotPolish then p1.trigger else nil) or (config[p1.event or ""] or (if p1.kind == "playtest" then "LaunchPlaytest" else "OpenGame"))
		local Playtest: string = if p1.kind == "playtest" then "Playtest" else "Game"
		local Text = p1.kind .. ":" .. p1.universeId
		local Entry = Tbl2[Text]
		local Ids = if FFlagBuildExperienceUnreadDotPolish and Entry ~= nil and Trigger == "OpenGame" then Entry.ids else nil
		local config2 = {
			universeId = tonumber(p1.universeId),
			placeId = if Ids == nil then nil else Ids.placeId,
			conversationId = if Ids == nil then nil else Ids.conversationId
		}
		
		if p1.result == "Cleared" then
			SendBuildExperienceEventModule("BUILD_UNREAD_DOT_CLEARED", config2, {
				trigger = Trigger,
				kind = Playtest,
				msSinceShown = if Entry == nil then nil else tostring((math.round((os.clock() - Entry.at) * 1000))),
				shownReasons = if Entry == nil then nil else Entry.reasons
			})
			Tbl2[Text] = nil
			
			return
		end
		if p1.result == "StillUnread" then
			SendBuildExperienceEventModule("BUILD_UNREAD_ACK_STILL_UNREAD", config2, {
				trigger = Trigger,
				kind = Playtest,
				msSinceShown = if Entry == nil then nil else tostring((math.round((os.clock() - Entry.at) * 1000))),
				shownReasons = if Entry == nil then nil else Entry.reasons
			})
			
			return
		else
			local Failure = p1.failure
			SendBuildExperienceEventModule("BUILD_UNREAD_ACK_FAILED", config2, {
				trigger = Trigger,
				kind = Playtest,
				error = if Failure == nil then "Unknown" else config1[Failure.kind] or "Unknown",
				httpStatusCode = if Failure == nil or Failure.httpStatusCode == nil then nil else tostring(Failure.httpStatusCode)
			})
		end
	end,
	reportUnreadDotShown = function(Surface, Kind, Text, Tbl1, p1)
		-- upvalues: FFlagBuildExperienceUnreadDotPolish (copy), Tbl2 (copy), Tbl (copy), SendBuildExperienceEventModule (copy)
		local Text1 = Surface .. ":" .. (Text or "")
		local Text2 = if Text == nil then nil else (if Kind == "Playtest" then "playtest:" else "game:") .. Text
		local v1 = if FFlagBuildExperienceUnreadDotPolish then p1 else nil
		local Entry = if Text2 == nil then nil else Tbl2[Text2]
		
		if not Tbl[Text1] then
			Tbl[Text1] = true
			local Reasons = nil
			
			if Tbl1 == nil or #Tbl1 == 0 then
				Reasons = nil
			else
				local Copy = table.clone(Tbl1)
				table.sort(Copy)
				Reasons = table.concat(Copy, ",")
			end
			if Text2 ~= nil then
				local Ids = if Entry == nil then nil else Entry.ids
				Tbl2[Text2] = {
					at = os.clock(),
					reasons = Reasons,
					ids = if v1 == nil then Ids elseif Ids == nil then v1 else {
						placeId = v1.placeId or Ids.placeId,
						conversationId = v1.conversationId or Ids.conversationId
					}
				}
			end
			SendBuildExperienceEventModule("BUILD_UNREAD_DOT_SHOWN", {
				universeId = if Text == nil then nil else tonumber(Text),
				placeId = if v1 == nil then nil else v1.placeId,
				conversationId = if v1 == nil then nil else v1.conversationId
			}, { surface = Surface, kind = Kind, reasons = Reasons })
			
			return
		elseif Entry ~= nil then
			local Ids = Entry.ids
			Entry.ids = if v1 == nil then Ids elseif Ids == nil then v1 else {
				placeId = v1.placeId or Ids.placeId,
				conversationId = v1.conversationId or Ids.conversationId
			}
		end
	end,
	forgetDot = function(Text, p1)
		-- upvalues: Tbl (copy), Tbl1 (copy)
		local Text1 = Text .. ":" .. (p1 or "")
		Tbl[Text1] = nil
		Tbl1[Text1] = nil
	end,
	reportUnreadDotOpened = function(Surface)
		-- upvalues: Tbl1 (copy), SendBuildExperienceEventModule (copy)
		local Text = Surface .. ":"
		
		if not Tbl1[Text] then
			Tbl1[Text] = true
			SendBuildExperienceEventModule("BUILD_UNREAD_DOT_OPENED", {}, { surface = Surface })
			
			return
		end
	end,
	reportUnreadRefresh = function(p1)
		-- upvalues: SendBuildExperienceEventModule (copy), config2 (copy), config1 (copy)
		local Failure = p1.failure
		local Summary = p1.summary
		local Count = p1.count
		local True = if Count == nil then nil elseif typeof(Count) == "boolean" then if Count then "true" else "false" else tostring(Count)
		local HasUnreadGames = if Summary == nil then nil else Summary.hasUnreadGames
		local True1 = if HasUnreadGames == nil then nil elseif typeof(HasUnreadGames) == "boolean" then if HasUnreadGames then "true" else "false" else tostring(HasUnreadGames)
		local HasUnreadPlaytests = if Summary == nil then nil else Summary.hasUnreadPlaytests
		local True2 = if HasUnreadPlaytests == nil then nil elseif typeof(HasUnreadPlaytests) == "boolean" then if HasUnreadPlaytests then "true" else "false" else tostring(HasUnreadPlaytests)
		local ReasonsVersion = if Summary == nil then nil else Summary.reasonsVersion
		local True3 = if ReasonsVersion == nil then nil elseif typeof(ReasonsVersion) == "boolean" then if ReasonsVersion then "true" else "false" else tostring(ReasonsVersion)
		local HttpStatusCode = if Failure == nil then nil else Failure.httpStatusCode
		SendBuildExperienceEventModule("BUILD_UNREAD_REFRESH", {}, {
			request = config2[p1.request] or "Unknown",
			context = p1.source,
			result = if Failure == nil then "Ready" else "Failed",
			durationMs = tostring((math.round(p1.durationMs))),
			count = True,
			summaryHasGames = True1,
			summaryHasPlaytests = True2,
			reasonsVersion = True3,
			error = if Failure == nil then nil else config1[Failure.kind] or "Unknown",
			httpStatusCode = if HttpStatusCode == nil then nil elseif typeof(HttpStatusCode) == "boolean" then if HttpStatusCode then "true" else "false" else tostring(HttpStatusCode)
		})
	end,
	reasonsByUniverseId = function(List)
		local t = {}
		
		if List == nil then
			return t
		end
		for _, value in List do
			t[value.universeId] = value.reasons
		end
		return t
	end,
	resetShownDots = function()
		-- upvalues: Tbl (copy), Tbl1 (copy), Tbl2 (copy)
		table.clear(Tbl)
		table.clear(Tbl1)
		table.clear(Tbl2)
	end
}