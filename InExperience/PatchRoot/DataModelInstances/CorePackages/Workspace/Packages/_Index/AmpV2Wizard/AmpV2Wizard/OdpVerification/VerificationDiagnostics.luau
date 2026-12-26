-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local _ = require(script.Parent.Types)

local function boundedIdentifier(Text: string) --[[ Line: 12 | Recovered 4 calls inlined by the compiler ]]
	return if typeof(Text) == "string" and #Text <= 128 and string.match(Text, "^[%w_%-]+$") then Text else nil
end

local function boundedMessage(Text: string)
	if typeof(Text) ~= "string" or Text == "" then
		return nil, nil
	elseif #Text <= 2048 then
		return Text, false
	else
		return string.sub(Text, 1, utf8.offset(Text, 0, 2049) - 1), true
	end
end

return {
	beginAttempt = function(Str: string, Method, Presentation, Str1: string, Str2: string)
		-- upvalues: Players (copy), HttpService (copy), boundedIdentifier (copy)
		local LocalPlayer = Players.LocalPlayer
		
		return {
			schemaVersion = 1,
			attemptId = HttpService:GenerateGUID(false),
			flowId = boundedIdentifier(Str1),
			analyticsSessionId = boundedIdentifier(Str2),
			odpSessionId = boundedIdentifier(Str),
			childUserIdAtStart = if LocalPlayer and LocalPlayer.UserId > 0 then LocalPlayer.UserId else nil,
			method = Method,
			presentation = Presentation
		}
	end,
	completeFailure = function(Tbl, FailureOrigin, p1: string, p2, p3, Text: string)
		-- upvalues: boundedIdentifier (copy)
		local Copy = table.clone(Tbl)
		Copy.clientOccurredAtMs = DateTime.now().UnixTimestampMillis
		Copy.failureOrigin = FailureOrigin
		Copy.inquiryId = boundedIdentifier(p1)
		
		if p2 then
			Copy.elapsedSinceNativeLaunchMs = math.max(0, (math.floor((os.clock() - p2) * 1000)))
		end
		if typeof(p3) == "EnumItem" then
			Copy.nativeResultType = p3.Name
		end
		local Segment = nil
		local DebugMessageTruncated = nil
		if typeof(Text) == "string" and Text ~= "" then
			if #Text <= 2048 then
				Segment = Text
				DebugMessageTruncated = false
			else
				Segment = string.sub(Text, 1, utf8.offset(Text, 0, 2049) - 1)
				DebugMessageTruncated = true
			end
		else
			Segment = nil
			DebugMessageTruncated = nil
		end
		Copy.debugMessage = Segment
		Copy.debugMessageTruncated = DebugMessageTruncated
		
		return Copy
	end
}