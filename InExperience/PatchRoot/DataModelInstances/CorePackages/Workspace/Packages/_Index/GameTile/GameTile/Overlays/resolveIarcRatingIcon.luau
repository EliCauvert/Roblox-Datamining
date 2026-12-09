local _ = require(script:FindFirstAncestor("GameTile").Parent.DataHydration)

local function _(ContentId, AspectRatio: number, IsMinimized)
	return if type(ContentId) == "string" and ContentId ~= "" and type(AspectRatio) == "number" and AspectRatio > 0 then {
		contentId = ContentId,
		aspectRatio = AspectRatio,
		isMinimized = IsMinimized
	} else nil
end

return function(p1, p2)
	if p1 and type(p1.ageRatingDisplayText) == "string" and p1.ageRatingDisplayText ~= "" then
		local RatingFullIconContentId = p1.ratingFullIconContentId
		local RatingFullIconAspectRatio: number = p1.ratingFullIconAspectRatio
		local Config = if type(RatingFullIconContentId) == "string" and RatingFullIconContentId ~= "" and type(RatingFullIconAspectRatio) == "number" and RatingFullIconAspectRatio > 0 then {
			isMinimized = false,
			contentId = RatingFullIconContentId,
			aspectRatio = RatingFullIconAspectRatio
		} else nil
		local RatingMinimizedIconContentId = p1.ratingMinimizedIconContentId
		local RatingMinimizedIconAspectRatio: number = p1.ratingMinimizedIconAspectRatio
		local Config1 = if type(RatingMinimizedIconContentId) == "string" and RatingMinimizedIconContentId ~= "" and type(RatingMinimizedIconAspectRatio) == "number" and RatingMinimizedIconAspectRatio > 0 then {
			isMinimized = true,
			contentId = RatingMinimizedIconContentId,
			aspectRatio = RatingMinimizedIconAspectRatio
		} else nil
		
		return if p2 then Config1 or Config else Config or Config1
	else
		return nil
	end
end