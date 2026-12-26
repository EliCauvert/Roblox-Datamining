-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local GetComposerMaxUtf16LengthModule = require(script.Parent.getComposerMaxUtf16Length)
local LimitUtf16LengthModule = require(script:FindFirstAncestor("BuildExperience").utils.limitUtf16Length)

return function(p1)
	-- upvalues: LimitUtf16LengthModule (copy), GetComposerMaxUtf16LengthModule (copy)
	return LimitUtf16LengthModule(p1, GetComposerMaxUtf16LengthModule())
end