-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local TModule = require(game:GetService("CorePackages").Packages.t)
local ConstantsModule = require(script.Parent.Parent.Constants)
local MaybeAssertModule = require(script.Parent.maybeAssert)

return function(Text)
	-- upvalues: MaybeAssertModule (copy), TModule (copy), ConstantsModule (copy)
	MaybeAssertModule(TModule.string(Text))
	
	if utf8.len(Text) == nil then
		return false
	end
	local Length = utf8.len(utf8.nfcnormalize(Text))
	
	if ConstantsModule.MAX_MESSAGE_LENGTH < Length then
		return false, Length
	else
		return true
	end
end