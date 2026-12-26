-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.8ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local _ = require(Parent.DataHydration.CreatorAgentChat)
local FFlagBuildExperienceUnreadDotPolish = require(Parent.SharedFlags).FFlagBuildExperienceUnreadDotPolish
local SendBuildExperienceEventModule = require(script.Parent.sendBuildExperienceEvent)
local Config = {
	openGame = "OpenGame",
	leaveChat = "LeaveChat",
	launchPlaytest = "LaunchPlaytest"
}
local Config1 = {
	timeout = "Timeout",
	transport = "Transport",
	http = "Http",
	rpc_error = "RpcError",
	unknown = "Unknown"
}
local Tbl = {}
local Tbl1 = {}
local Tbl2 = {}

local function elapsedMs(At): string --[[ Line: 32 | Recovered 3 calls inlined by the compiler ]]
	return (tostring((math.round((os.clock() - At) * 1000))))
end

local function joinReasons(Tbl): string?
	if Tbl == nil or #Tbl == 0 then
		return nil
	else
		local Copy = table.clone(Tbl)
		table.sort(Copy)
		
		return table.concat(Copy, ",")
	end
end

local function toBooleanString(p1): string
	return if p1 then "true" else "false"
end

local function rowGranularity(UniverseId, p1)
	return {
		universeId = UniverseId,
		placeId = if p1 == nil then nil else p1.placeId,
		conversationId = if p1 == nil then nil else p1.conversationId
	}
end

local function mergeIds(Ids, p1) --[[ Line: 63 | Recovered 2 calls inlined by the compiler ]]
	return if p1 == nil then Ids elseif Ids == nil then p1 else {
		placeId = p1.placeId or Ids.placeId,
		conversationId = p1.conversationId or Ids.conversationId
	}
end

local function shownParameters(Trigger, Kind, p1)
	-- upvalues: elapsedMs (copy)
	return {
		trigger = Trigger,
		kind = Kind,
		msSinceShown = if p1 == nil then nil else elapsedMs(p1.at),
		shownReasons = if p1 == nil then nil else p1.reasons
	}
end

local Config2 = {
	summary = "Summary",
	game = "GameList",
	playtest = "PlaytestList"
}

local function optionalString(Count) --[[ Line: 200 | Recovered 5 calls inlined by the compiler ]]
	return if Count == nil then nil elseif typeof(Count) == "boolean" then if Count then "true" else "false" else tostring(Count)
end

return {
	reportUnreadAck = function(p1)
		-- upvalues: FFlagBuildExperienceUnreadDotPolish (copy), Config (copy), Tbl2 (copy), SendBuildExperienceEventModule (copy), Config1 (copy), elapsedMs (copy)
		local Trigger = (if FFlagBuildExperienceUnreadDotPolish then p1.trigger else nil) or (Config[p1.event or ""] or (if p1.kind == "playtest" then "LaunchPlaytest" else "OpenGame"))
		local Playtest: string = if p1.kind == "playtest" then "Playtest" else "Game"
		local Text = p1.kind .. ":" .. p1.universeId
		local Entry = Tbl2[Text]
		local Ids = if FFlagBuildExperienceUnreadDotPolish and Entry ~= nil and Trigger == "OpenGame" then Entry.ids else nil
		local Data = {
			universeId = tonumber(p1.universeId),
			placeId = if Ids == nil then nil else Ids.placeId,
			conversationId = if Ids == nil then nil else Ids.conversationId
		}
		
		if p1.result == "Cleared" then
			SendBuildExperienceEventModule("BUILD_UNREAD_DOT_CLEARED", Data, {
				trigger = Trigger,
				kind = Playtest,
				msSinceShown = if Entry == nil then nil else elapsedMs(Entry.at),
				shownReasons = if Entry == nil then nil else Entry.reasons
			})
			Tbl2[Text] = nil
			
			return
		end
		if p1.result == "StillUnread" then
			SendBuildExperienceEventModule("BUILD_UNREAD_ACK_STILL_UNREAD", Data, {
				trigger = Trigger,
				kind = Playtest,
				msSinceShown = if Entry == nil then nil else elapsedMs(Entry.at),
				shownReasons = if Entry == nil then nil else Entry.reasons
			})
		else
			local Failure = p1.failure
			SendBuildExperienceEventModule("BUILD_UNREAD_ACK_FAILED", Data, {
				trigger = Trigger,
				kind = Playtest,
				error = if Failure == nil then "Unknown" else Config1[Failure.kind] or "Unknown",
				httpStatusCode = if Failure == nil or Failure.httpStatusCode == nil then nil else tostring(Failure.httpStatusCode)
			})
		end
	end,
	reportUnreadDotShown = function(Surface, Kind, Text, Tbl1, p1)
		-- upvalues: FFlagBuildExperienceUnreadDotPolish (copy), Tbl2 (copy), Tbl (copy), SendBuildExperienceEventModule (copy), mergeIds (copy)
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
					ids = mergeIds(Ids, v1)
				}
			end
			SendBuildExperienceEventModule("BUILD_UNREAD_DOT_SHOWN", {
				universeId = if Text == nil then nil else tonumber(Text),
				placeId = if v1 == nil then nil else v1.placeId,
				conversationId = if v1 == nil then nil else v1.conversationId
			}, { surface = Surface, kind = Kind, reasons = Reasons })
		elseif Entry ~= nil then
			local Ids = Entry.ids
			Entry.ids = mergeIds(Ids, v1)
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
		end
	end,
	reportUnreadRefresh = function(p1)
		-- upvalues: SendBuildExperienceEventModule (copy), Config2 (copy), Config1 (copy), optionalString (copy)
		local Failure = p1.failure
		local Summary = p1.summary
		local Count = p1.count
		local OptionalStringResult = optionalString(Count)
		local HasUnreadGames = if Summary == nil then nil else Summary.hasUnreadGames
		local OptionalStringResult1 = optionalString(HasUnreadGames)
		local HasUnreadPlaytests = if Summary == nil then nil else Summary.hasUnreadPlaytests
		local OptionalStringResult2 = optionalString(HasUnreadPlaytests)
		local ReasonsVersion = if Summary == nil then nil else Summary.reasonsVersion
		local OptionalStringResult3 = optionalString(ReasonsVersion)
		local HttpStatusCode = if Failure == nil then nil else Failure.httpStatusCode
		SendBuildExperienceEventModule("BUILD_UNREAD_REFRESH", {}, {
			request = Config2[p1.request] or "Unknown",
			context = p1.source,
			result = if Failure == nil then "Ready" else "Failed",
			durationMs = tostring((math.round(p1.durationMs))),
			count = OptionalStringResult,
			summaryHasGames = OptionalStringResult1,
			summaryHasPlaytests = OptionalStringResult2,
			reasonsVersion = OptionalStringResult3,
			error = if Failure == nil then nil else Config1[Failure.kind] or "Unknown",
			httpStatusCode = optionalString(HttpStatusCode)
		})
	end,
	reasonsByUniverseId = function(List)
		local T = {}
		
		if List == nil then
			return T
		end
		for _, Value in List do
			T[Value.universeId] = Value.reasons
		end
		return T
	end,
	resetShownDots = function()
		-- upvalues: Tbl (copy), Tbl1 (copy), Tbl2 (copy)
		table.clear(Tbl)
		table.clear(Tbl1)
		table.clear(Tbl2)
	end
}