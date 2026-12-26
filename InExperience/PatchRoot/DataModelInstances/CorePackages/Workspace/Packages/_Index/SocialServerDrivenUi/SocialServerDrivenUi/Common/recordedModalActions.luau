-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script:FindFirstAncestor("SocialServerDrivenUi").Parent.AppChatNetworking)
local ModalAction = { View = "RecordHasSeen", Close = "RecordDontShowAgain" }
local Map = {
	[ModalAction.View] = "record_has_seen",
	[ModalAction.Close] = "record_dont_show_again"
}

return {
	ModalAction = ModalAction,
	toRecordedModalAction = function(p1)
		-- upvalues: Map (copy)
		return if typeof(p1) == "string" then Map[p1] else nil
	end
}