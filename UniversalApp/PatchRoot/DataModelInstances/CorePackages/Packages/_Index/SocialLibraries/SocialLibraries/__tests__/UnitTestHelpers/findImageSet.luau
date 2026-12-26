-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local UIBlox = require(script:FindFirstAncestor("SocialLibraries").dependencies).UIBlox

return function(p1)
	-- upvalues: UIBlox (copy)
	local Image = UIBlox.App.ImageSet.Images[p1]
	
	return {
		Image = Image.Image,
		ImageRectSize = Image.ImageRectSize,
		ImageRectOffset = Image.ImageRectOffset
	}
end