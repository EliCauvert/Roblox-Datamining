-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Array = require(script.Parent.Parent.Parent.LuauPolyfill).Array
local _ = require(script.Parent.Parent.language.ast)

function concatAST(List)
	-- upvalues: Array (copy)
	local ConcatResult = {}
	
	for _, Value in ipairs(List) do
		ConcatResult = Array.concat(ConcatResult, Value.definitions)
	end
	return { kind = "Document", definitions = ConcatResult }
end

return { concatAST = concatAST }