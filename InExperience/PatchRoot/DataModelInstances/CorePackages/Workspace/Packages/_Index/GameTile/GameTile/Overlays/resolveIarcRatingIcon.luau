-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local _ = require(script:FindFirstAncestor("GameTile").Parent.DataHydration)

local function toIcon(ContentId, AspectRatio: number, IsMinimized)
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
		local Data = if type(RatingFullIconContentId) == "string" and RatingFullIconContentId ~= "" and type(RatingFullIconAspectRatio) == "number" and RatingFullIconAspectRatio > 0 then {
			isMinimized = false,
			contentId = RatingFullIconContentId,
			aspectRatio = RatingFullIconAspectRatio
		} else nil
		local RatingMinimizedIconContentId = p1.ratingMinimizedIconContentId
		local RatingMinimizedIconAspectRatio: number = p1.ratingMinimizedIconAspectRatio
		local Data1 = if type(RatingMinimizedIconContentId) == "string" and RatingMinimizedIconContentId ~= "" and type(RatingMinimizedIconAspectRatio) == "number" and RatingMinimizedIconAspectRatio > 0 then {
			isMinimized = true,
			contentId = RatingMinimizedIconContentId,
			aspectRatio = RatingMinimizedIconAspectRatio
		} else nil
		
		return if p2 then Data1 or Data else Data or Data1
	else
		return nil
	end
end