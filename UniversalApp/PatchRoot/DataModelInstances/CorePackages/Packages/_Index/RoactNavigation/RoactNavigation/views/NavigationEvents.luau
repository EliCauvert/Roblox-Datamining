-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script.Parent.Parent
local ReactModule = require(Parent.Parent.React)
local WithNavigationModule = require(script.Parent.withNavigation)
local EventsModule = require(Parent.Events)
local Map = {
	[EventsModule.WillFocus] = "onWillFocus",
	[EventsModule.DidFocus] = "onDidFocus",
	[EventsModule.WillBlur] = "onWillBlur",
	[EventsModule.DidBlur] = "onDidBlur"
}
local NavigationEvents = ReactModule.Component:extend("NavigationEvents")

function NavigationEvents.didMount(p1)
	p1:subscribeAll()
end

function NavigationEvents.didUpdate(p1, p2)
	if p1.props.navigation ~= p2.navigation then
		p1:removeAll()
		p1:subscribeAll()
	end
end

function NavigationEvents.willUnmount(p1)
	p1:removeAll()
end

function NavigationEvents.getPropListener(p1, p2)
	-- upvalues: Map (copy)
	return p1.props[Map[p2]]
end

function NavigationEvents.subscribeAll(p1)
	-- upvalues: Map (copy)
	local Navigation = p1.props.navigation
	p1.subscriptions = {}
	
	for i in Map do
		p1.subscriptions[i] = Navigation.addListener(i, function(...)
			-- upvalues: p1 (copy), i (copy)
			local PropListener: (any) -> () = p1:getPropListener(i)
			
			if PropListener then
				PropListener(...)
			end
		end)
	end
end

function NavigationEvents.removeAll(p2)
	-- upvalues: Map (copy)
	for i in Map do
		local Subscription = p2.subscriptions[i]
		
		if Subscription then
			Subscription.remove()
			p2.subscriptions[i] = nil
		end
	end
end

function NavigationEvents:render()
	return nil
end

return WithNavigationModule(NavigationEvents)