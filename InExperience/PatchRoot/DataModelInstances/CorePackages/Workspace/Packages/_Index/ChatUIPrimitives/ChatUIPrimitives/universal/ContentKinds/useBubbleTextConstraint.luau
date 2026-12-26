-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ReactModule = require(script:FindFirstAncestor("ChatUIPrimitives").Parent.React)
local SizingModule = require(script.Parent.Parent.Sizing)

return function()
	-- upvalues: SizingModule (copy), ReactModule (copy)
	local ContentMaxWidth = SizingModule.useSizing().bubble.contentMaxWidth
	
	return ReactModule.useMemo(function()
		-- upvalues: ContentMaxWidth (copy)
		return {
			MinSize = Vector2.new(0, 0),
			MaxSize = Vector2.new(ContentMaxWidth, math.huge)
		}
	end, { ContentMaxWidth })
end