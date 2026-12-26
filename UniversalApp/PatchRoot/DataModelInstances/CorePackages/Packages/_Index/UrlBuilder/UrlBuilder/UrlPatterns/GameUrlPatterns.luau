-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local AppsFlyerUtilModule = require(script.Parent.utils.AppsFlyerUtil)

return function(p1)
	-- upvalues: AppsFlyerUtilModule (copy)
	local T = {}
	T.info = {
		webpage = p1.fromString("www:games/{placeId}"),
		store = p1.fromString("www:games/store-section/{universeId}"),
		badges = p1.fromString("www:games/badges-section/{universeId}"),
		servers = p1.fromString("www:games/servers-section/{universeId}"),
		serversPreopenCreateVip = p1.fromString("www:games/servers-section-preopen-create-vip/{universeId}"),
		group = p1.fromString("www:communities/{creatorId}"),
		user = p1.fromString("www:users/{creatorId}/profile"),
		pass = p1.fromString("www:game-pass/{passId}"),
		creator = function(p2)
			-- upvalues: T (copy)
			if p2.creatorType == "Group" then
				return T.info.group(p2)
			elseif p2.creatorType == "User" then
				return T.info.user(p2)
			else
				warn(string.format("%s - unknown creatorType of %s", tostring(script.name), (tostring(p2.creatorType))))
				
				return nil
			end
		end,
		appsflyer = function(p2)
			-- upvalues: p1 (copy), AppsFlyerUtilModule (upval), T (copy)
			local Description = p2.description
			local Image = p2.image
			local Title = p2.title
			
			if Description and Image and Title then
				return p1.fromString("appsflyer:Ebh5?pid=share&is_retargeting=true&af_og_title={title}&af_og_image={image}&af_og_description={description}&af_dp={mobileUrl}&af_web_dp={webUrl}")({
					image = Image,
					title = Title,
					description = AppsFlyerUtilModule.sanitizeDescription(Description),
					mobileUrl = p1.fromString("mobilenav:game_details?gameId={universeId}")(p2),
					webUrl = T.info.webpage(p2)
				})
			else
				return p1.fromString("appsflyer:Ebh5?pid=share&is_retargeting=true&af_dp={mobileUrl}&af_web_dp={webUrl}")({
					mobileUrl = p1.fromString("mobilenav:game_details?gameId={universeId}")(p2),
					webUrl = T.info.webpage(p2)
				})
			end
		end
	}
	T.details = p1.fromString("games:games?{universeIds}")
	T.playability = p1.fromString("games:games/multiget-playability-status?{universeIds}")
	T.media = p1.fromString("games:games/{universeId}/media")
	T.favorite = p1.fromString("games:games/{universeId}/favorites")
	T.social = p1.fromString("games:games/{universeId}/social-links/list")
	T.recommended = p1.fromString("games:games/recommendations/game/{universeId}?{paginationKey|}&{maxRows|6}")
	T.thumbnail = p1.fromString("games:games/game-thumbnails?{height|150}&{width|150}&{imageTokens}")
	T.vote = {
		all = p1.fromString("games:games/{universeId}/votes"),
		get = p1.fromString("games:games/{universeId}/votes/user"),
		set = p1.fromString("games:games/{universeId}/user-votes")
	}
	T.follow = {
		get = p1.fromString("followings:users/{userId}/universes/{universeId}/status"),
		set = p1.fromString("followings:users/{userId}/universes/{universeId}")
	}
	T.report = p1.fromString("www:abusereport/asset?id={placeId}")
	T.place = p1.fromString("games:games/multiget-place-details?{placeIds}")
	
	return T
end