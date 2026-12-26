-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent.Parent
local CheckAndSendEventModule = require(Parent.Utils.checkAndSendEvent)
local FFlagLuaAppSsoLinkCandidateModule = require(Parent.Flags.FFlagLuaAppSsoLinkCandidate)

return function(p1, State, Field, ErrorCode, AssociatedText, Origin)
	-- upvalues: FFlagLuaAppSsoLinkCandidateModule (copy), CheckAndSendEventModule (copy)
	local T = {}
	
	if State then
		T.state = State
	end
	if Field then
		T.field = Field
	end
	if ErrorCode then
		T.errorCode = ErrorCode
	end
	if AssociatedText then
		T.associatedText = AssociatedText
	end
	if FFlagLuaAppSsoLinkCandidateModule and Origin then
		T.origin = Origin
	end
	CheckAndSendEventModule(p1, "authMsgShown", T)
end