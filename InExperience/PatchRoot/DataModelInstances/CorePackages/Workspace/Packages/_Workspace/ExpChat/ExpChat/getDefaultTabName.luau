-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local IsGlobalTabFirstModule = require(ExpChat.isGlobalTabFirst)
local FFlagExpChatGlobalTabDefaultModule = require(ExpChat.Flags.FFlagExpChatGlobalTabDefault)

return function(p1)
	-- upvalues: FFlagExpChatGlobalTabDefaultModule (copy), IsGlobalTabFirstModule (copy)
	return if FFlagExpChatGlobalTabDefaultModule and IsGlobalTabFirstModule() and p1.RBXGlobal ~= nil then "RBXGlobal" elseif p1.RBXGeneral == nil then nil else "RBXGeneral"
end