-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local CheckAndSendEventModule = require(script.Parent.Parent.Utils.checkAndSendEvent)

return function(p1, Btn, State, Url, Is_alt_attempt, Origin, Ctype, AssociatedText)
	-- upvalues: CheckAndSendEventModule (copy)
	local T = {}
	
	if Btn then
		T.btn = Btn
	end
	if State then
		T.state = State
	end
	if Url then
		T.url = Url
	end
	if Is_alt_attempt ~= nil then
		T.is_alt_attempt = Is_alt_attempt
	end
	if Origin then
		T.origin = Origin
	end
	if Ctype then
		T.ctype = Ctype
	end
	if AssociatedText then
		T.associatedText = AssociatedText
	end
	CheckAndSendEventModule(p1, "authButtonClick", T)
end