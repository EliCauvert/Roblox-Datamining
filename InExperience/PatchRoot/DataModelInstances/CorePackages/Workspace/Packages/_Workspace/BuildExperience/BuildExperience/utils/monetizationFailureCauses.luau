-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ImageConfig = {
	imageInReview = "The generated image is still under review.",
	imagePreparing = "The generated image is still being prepared.",
	imageTooLarge = "The generated image exceeds the 5 MB limit.",
	imageTimedOut = "The generated image could not be downloaded in time.",
	imageFailed = "The generated image could not be downloaded.",
	moderated = "Roblox moderation altered this product's text.",
	noUniverse = "No universe is associated with this session."
}

return {
	MESSAGES = ImageConfig,
	classify = function(Text: string)
		-- upvalues: ImageConfig (copy)
		if Text == nil then
			return nil
		end
		for i, Value in ImageConfig do
			if string.find(Text, Value, 1, true) ~= nil then
				return i
			end
		end
		return nil
	end
}