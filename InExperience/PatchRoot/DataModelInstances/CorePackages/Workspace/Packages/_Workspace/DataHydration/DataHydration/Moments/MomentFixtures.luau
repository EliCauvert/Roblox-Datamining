-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local MomentStatus = require(script:FindFirstAncestor("DataHydration").Parent.MomentsTypes).Enums.MomentStatus
local List = {
	{ placeId = 185655149, universeId = 8357232245 },
	{ placeId = 920587237, universeId = 245662005 },
	{ placeId = 6516141723, universeId = 2440500276 },
	{ placeId = 4924922222, universeId = 1685831367 }
}
local List1 = {
	9113446962, 1062804083, 10067664364, 11045762650, 3358829679, 2649867028,
	7715672989, 3617978804, 10378728341, 10790642201, 2539415890
}
local List2 = {
	5608386285, 5608368298, 5670824523, 5608370112, 5608330602, 5608310319,
	5670809466, 5608327482, 5608304953, 5608281849
}
local List3 = {
	8508980527, 109251559, 78447821, 595029580, 394647606, 68073547, 3537138
}
local List4 = { 1848354536, 5410086218, 139180277700549, 139434270800490 }
local List5 = {
	"first try, no way", "we actually cooked today", "had to clip this one",
	"caught it in 4k", "POV: the plan finally worked", "blink and you'll miss it",
	"best run i've had", "ok that was actually clean", "10/10 would run it back",
	"real ones were here", "the comeback nobody saw coming", "saving this forever",
	"certified moment fr", "me when it all comes together",
	"took way too many tries", "we move regardless", "outplayed and not sorry",
	"this one's going in the highlights", "trust the process they said",
	"peak gameplay right here"
}
local List6 = {
	"rbxasset://textures/ui/Moments/Reactions/thumbs-up-large.png",
	"rbxasset://textures/ui/Moments/Reactions/heart-large.png",
	"rbxasset://textures/ui/Moments/Reactions/laugh-joy-large.png",
	"rbxasset://textures/ui/Moments/Reactions/fire-large.png",
	"rbxasset://textures/ui/Moments/Reactions/crying-large.png",
	"rbxasset://textures/ui/Moments/Reactions/skull-large.png"
}

local function rngFor(Scale: number)
	return Random.new(Scale * 2654435761 + 2026)
end

local function cycle(p1, p2: number) --[[ Line: 137 | Recovered 4 calls inlined by the compiler ]]
	return p1[(p2 - 1) % #p1 + 1]
end

local function makeMomentFeedItem(A: number)
	-- upvalues: List5 (copy), List (copy), List1 (copy), List4 (copy), List6 (copy), List3 (copy), List2 (copy), MomentStatus (copy), cycle (copy)
	local _Random = Random.new(A * 2654435761 + 2026)
	local NextNumberResult: number = _Random:NextNumber()
	local IsNextNumberResultBelow: boolean = A > 1 and NextNumberResult < 0.28
	local Item = List5[_Random:NextInteger(1, #List5)]
	local Item1 = List[_Random:NextInteger(1, #List)]
	local Item2 = List1[_Random:NextInteger(1, #List1)]
	local NextNumberResult1: number = _Random:NextNumber()
	local NextIntegerResult = _Random:NextInteger(0, 12)
	local IsNextNumberResultBelow1: boolean = #List4 > 0 and (IsNextNumberResultBelow or NextNumberResult1 < 0.45)
	
	return {
		kind = "moment",
		moment = {
			isModerated = false,
			assetId = if IsNextNumberResultBelow then cycle(List3, A) else cycle(List2, A),
			creatorId = Item2,
			momentId = `mock-moment-{A}`,
			status = MomentStatus.Public,
			metadata = {
				assetTotalDuration = 10,
				captureType = if IsNextNumberResultBelow then Enum.CaptureType.Screenshot else Enum.CaptureType.Video,
				description = Item,
				placeId = Item1.placeId,
				universeId = Item1.universeId,
				edits = {
					music = if IsNextNumberResultBelow1 then { assetId = cycle(List4, A), startTime = NextIntegerResult } else nil,
					stickerOverlays = if _Random:NextNumber() < 0.6 then {
						{
							rotation = 0,
							scale = 1,
							zIndex = 1,
							stickerURI = cycle(List6, A),
							position = UDim2.fromScale(_Random:NextNumber() * 0.6 + 0.2, _Random:NextNumber() * 0.5 + 0.25),
							stickerSize = _Random:NextInteger(50, 200)
						}
					} else nil
				}
			},
			recommendationMetadata = {
				configName = "MaximizeJoins",
				locationId = "Trending",
				feedItemId = `mock-item-{A}`,
				tracingId = `mock-trace-{A}`
			}
		}
	}
end

return {
	makeMomentFeedItem = makeMomentFeedItem,
	buildMomentFeedItems = function(A: number, B: number)
		-- upvalues: makeMomentFeedItem (copy)
		local List = {}
		
		for i = 0, B - 1 do
			table.insert(List, (makeMomentFeedItem(A + i)))
		end
		return List
	end
}