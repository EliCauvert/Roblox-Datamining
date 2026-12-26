-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local _ = require(Parent.MomentsCommon)
local _ = require(Parent.MomentsTypes)

local function getDigestVariant(p1) --[[ Line: 22 | Recovered 1 call inlined by the compiler ]]
	return if p1.kind == "rollup" then if p1.category == "commenter" then "commenterLikedComments" elseif p1.category == "creator" then if (p1.counts.moments or 1) <= 1 then "creatorMoment" else "creatorMoments" else nil else nil
end

return function(p1, p2)
	-- upvalues: getDigestVariant (copy)
	local DigestVariant = getDigestVariant(p1)
	
	return {
		kind = p1.kind,
		feedItemId = if p1.feedItemId == "" then nil else p1.feedItemId,
		commentId = p1.commentId,
		actorCount = tostring(p1.counts.commenters or #p1.actorUserIds),
		trigger = if p2 == nil then nil else p2,
		digestVariant = if DigestVariant == nil then nil else DigestVariant
	}
end