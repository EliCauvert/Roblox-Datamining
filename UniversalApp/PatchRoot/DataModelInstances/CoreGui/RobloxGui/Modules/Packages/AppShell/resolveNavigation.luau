return function(p1, p2, p3, Screen)
	if p3.routes[Screen] == nil then
		return { kind = "unknown" }
	end
	local ViewContainer = p2.viewContainers[Screen]
	
	if ViewContainer ~= nil then
		return {
			kind = "switchView",
			container = ViewContainer,
			view = Screen,
			isPushed = p2.bar[ViewContainer] == nil
		}
	elseif p2.bar[Screen] == nil then
		local Route = p1.routes[Screen]
		
		return if Route and Route.contextual then { kind = "enterContextual", screen = Screen } else {
			kind = "push",
			region = if Route and Route.region == "support" then "support" else "content"
		}
	else
		return { kind = "switchScreen", screen = Screen }
	end
end