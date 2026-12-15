local _ = require(script.Components.CarouselUserTile.CarouselUserTile)

return {
	["jest.config"] = script["jest.config"],
	Actions = require(script.Actions),
	Components = require(script.Components),
	Enums = require(script.Enums),
	Utils = require(script.Utils),
	Hooks = require(script.Hooks),
	Stores = {
		GetChatEntryConfigStore = require(script.Stores.GetChatEntryConfigStore)
	}
}