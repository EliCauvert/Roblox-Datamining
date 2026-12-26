-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local MutedErrorModule = require(script.Parent.mutedError)
game:DefineFastString("SuppressMutedErrorKeys", "")

local function getFStringSuppressMutedErrorKeys()
	return game:GetFastString("SuppressMutedErrorKeys")
end

local SuppressMutedErrorKeysFastString = ""
local T = {}

local function shouldSuppressMutedError(p1)
	-- upvalues: SuppressMutedErrorKeysFastString (ref), T (ref)
	local SuppressMutedErrorKeysFastString1: string = game:GetFastString("SuppressMutedErrorKeys")
	
	if SuppressMutedErrorKeysFastString1 ~= SuppressMutedErrorKeysFastString then
		SuppressMutedErrorKeysFastString = SuppressMutedErrorKeysFastString1
		T = {}
		
		for _, Value in SuppressMutedErrorKeysFastString1:split(",") do
			T[Value] = true
		end
	end
	return T[p1] or false
end

return function(p2, p3, p4)
	-- upvalues: shouldSuppressMutedError (copy), MutedErrorModule (copy)
	if not shouldSuppressMutedError(p2) then
		MutedErrorModule(p3, p4)
	end
end