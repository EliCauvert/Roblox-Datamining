-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ViewportAutoplayAnchorTileTagModule = require(script.Parent.ViewportAutoplayAnchorTileTag)
local LuaAppVideoAutoplayAnchorTileCount = game:DefineFastInt("LuaAppVideoAutoplayAnchorTileCount", 2)

return function(p1)
	-- upvalues: LuaAppVideoAutoplayAnchorTileCount (copy), ViewportAutoplayAnchorTileTagModule (copy)
	return if p1 <= LuaAppVideoAutoplayAnchorTileCount then ViewportAutoplayAnchorTileTagModule else nil
end