-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local _ = require(script:FindFirstAncestor("DataHydration").Parent.MomentsTypes)
local Config = {
	feedItemId = "aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa",
	commentId = "bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb",
	secondCommentId = "cccccccc-cccc-cccc-cccc-cccccccccccc",
	otherFeedItemId = "dddddddd-dddd-dddd-dddd-dddddddddddd",
	otherCommentId = "eeeeeeee-eeee-eeee-eeee-eeeeeeeeeeee",
	nonexistentCommentId = "ffffffff-ffff-ffff-ffff-ffffffffffff",
	thumbsUpEmoteId = "ceaa4d10-c6e5-4dbe-97ef-9c2ee37f9a30",
	unknownEmoteId = "b19f82d3-774b-45a3-a9f7-729d643d126e"
}
local Config1 = {
	roblox = {
		userId = "1",
		username = "Roblox",
		displayName = "Roblox",
		hasVerifiedBadge = true
	},
	builderman = {
		userId = "156",
		username = "builderman",
		displayName = "builderman",
		hasVerifiedBadge = true
	},
	shedletsky = {
		userId = "261",
		username = "Shedletsky",
		displayName = "Shedletsky"
	},
	sceleratis = {
		userId = "1237666",
		username = "Sceleratis",
		displayName = "Sceleratis"
	},
	webGL3D = {
		userId = "48103520",
		username = "WebGL3D",
		displayName = "WebGL3D"
	},
	unavailableAvatar = { userId = "999999999999999" },
	malformedAvatar = { userId = "not-a-user-id" }
}
local Data = {
	AUTHORS = Config1,
	ERRORS = {
		TextFilterRejected = {
			errorCode = "TextFilterRejected",
			message = "text did not pass filter"
		},
		RateLimited = { errorCode = "RateLimited", message = "too many requests" },
		ViewerNotEligibleToReact = {
			errorCode = "ViewerNotEligibleToReact",
			message = "the viewer cannot react to comments"
		}
	},
	REACTION_IDS = Config,
	REACTIONS = {
		empty = { userReaction = nil, counts = {} },
		selectedThumbsUp = {
			counts = { { count = 3, emoteId = Config.thumbsUpEmoteId } },
			userReaction = { emoteId = Config.thumbsUpEmoteId }
		},
		selectedUnknown = {
			counts = { { count = 1, emoteId = Config.unknownEmoteId } },
			userReaction = { emoteId = Config.unknownEmoteId }
		}
	},
	makeComment = function(List)
		-- upvalues: Config1 (copy)
		local Data = {
			commentId = "c-1",
			feedItemId = "feed-1",
			status = "Active",
			text = "This moment is fire",
			createdAt = "2026-08-12T12:00:00Z",
			isAuthoredByViewer = false,
			author = Config1.roblox
		}
		
		if List then
			for i, Value in List do
				Data[i] = Value
			end
		end
		return Data
	end,
	makeEnvelope = function(List)
		local Config = {
			count = 25,
			countIsCapped = false,
			creatorEnabled = true,
			viewerCanRead = true,
			viewerCanWrite = true
		}
		
		if List then
			for i, Value in List do
				Config[i] = Value
			end
		end
		return Config
	end
}
local Config2 = { count = 99, countIsCapped = true }
local CappedEnvelope = {
	count = 25,
	countIsCapped = false,
	creatorEnabled = true,
	viewerCanRead = true,
	viewerCanWrite = true
}

if Config2 then
	for i, Value in Config2 do
		CappedEnvelope[i] = Value
	end
end
Data.cappedEnvelope = CappedEnvelope

return Data