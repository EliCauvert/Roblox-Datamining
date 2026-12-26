-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local MessageBus = require(Parent1.MessageBus).MessageBus
local TModule = require(Parent1.t)
local Data = {
	mid = MessageBus.getMessageId("Game", "openSurvey"),
	validateParams = TModule.strictInterface({
		eventType = TModule.valueOf((require(Parent.Enums.WebViewEventType))),
		customProps = TModule.optional(TModule.table)
	})
}

return {
	publishSurveyEvent = function(EventType)
		-- upvalues: MessageBus (copy), Data (copy)
		MessageBus.publish(Data, { eventType = EventType })
	end,
	OPEN_SURVEY_EVENT_DESCRIPTOR = Data
}