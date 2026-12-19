local LuauPolyfillModule = require(script.Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Error1 = LuauPolyfillModule.Error
local Object = LuauPolyfillModule.Object
local DispatchEventModule = require(script.Parent.jsHelpers.dispatchEvent)
local EventsModule = {}
local GetConfigFunction = require(script.Parent.config).getConfig
local _ = require(script.Parent.helpers).getWindowFromNode
local EventMapModule = require(script.Parent["event-map"])
local EventMap = EventMapModule.eventMap
local _ = EventMapModule.eventAliasMap
local self = setmetatable({}, {
	__call = function(_, p1, p2, p3)
		-- upvalues: GetConfigFunction (copy), Error1 (copy), DispatchEventModule (copy)
		return GetConfigFunction().eventWrapper(function()
			-- upvalues: p2 (copy), Error1 (upval), p1 (copy), DispatchEventModule (upval), p3 (copy)
			if not p2 then
				error(Error1.new("Unable to fire an event - please provide an event object."))
			end
			if not p1 then
				error(Error1.new(("Unable to fire a \"%s\" event - please provide an Instance."):format(p2)))
			end
			return DispatchEventModule(p1, p2, p3)
		end)
	end
})
Array.forEach(Object.keys(EventMap), function(Key)
	-- upvalues: self (copy)
	self[Key] = function(p1, p2)
		-- upvalues: self (upval), Key (copy)
		return self(p1, Key, p2)
	end
end)
EventsModule.fireEvent = self

return EventsModule