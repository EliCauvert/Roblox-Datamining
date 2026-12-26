-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local ListBlockModule = require(script:FindFirstAncestor("CommonMark").node.ListBlock)

return function()
	-- upvalues: ListBlockModule (copy)
	local BulletList = ListBlockModule.new("BulletList")
	BulletList.marker = nil
	
	return BulletList
end