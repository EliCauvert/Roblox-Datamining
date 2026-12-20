local ActionMapModule = require(script:FindFirstAncestor("AppChromeContributions").Parent.Adaptivity.Input.actionMap)
local config = {
	HoldToPlay = "CommonUI.Features.Label.ControllerBar.ToPlaySuffix",
	Search = "CommonUI.Features.Label.ControllerBar.Search",
	NavigateBack = "CommonUI.Controls.Action.Back",
	ScrollUp = "Feature.Accessibility.Action.ScrollUp",
	ScrollDown = "Feature.Accessibility.Action.ScrollDown"
}
local t = {}
local Events = { "HoldToPlay", "Search" }
local Events1 = {
	"HoldToPlay",
	"Search",
	"NavigateBack",
	"ScrollUp",
	"ScrollDown"
}

for i, action in ActionMapModule.actions do
	if action.hold ~= nil then
		t[i] = true
	end
end
local config1 = { HoldToPlay = "Common.VisitGame.Label.Play" }

local function gamepadItems(p1)
	-- upvalues: Events (copy), config1 (copy), config (copy), ActionMapModule (copy)
	local List = {}
	
	for _, event in Events do
		local Entry = config1[event] or config[event]
		for _, value in ActionMapModule.bindings(event, "Gamepad") do
			if p1[value] == event and Entry ~= nil then
				table.insert(List, { event = event, keyCodes = { value }, labelKey = Entry })
			end
		end
	end
	for _, value1 in ActionMapModule.bindings("NavigateBack", "Gamepad") do
		if p1[value1] == "NavigateBack" then
			table.insert(List, {
				event = "NavigateBack",
				labelKey = "CommonUI.Controls.Action.Back",
				keyCodes = { value1 }
			})
			
			return List
		end
	end
	return List
end

local function keyboardItems(List2)
	-- upvalues: ActionMapModule (copy), Events1 (copy), config (copy)
	local t = {}
	
	for i, value in List2 do
		if ActionMapModule.deviceOf(i) ~= "Gamepad" then
			local List1 = t[value] or {}
			table.insert(List1, i)
			t[value] = List1
		end
	end
	local List3 = {}
	
	for _, Event in Events1 do
		local List = t[Event]
		
		if List ~= nil then
			table.sort(List, function(A, B): boolean
				return A.Value < B.Value
			end)
			table.insert(List3, { event = Event, keyCodes = List, labelKey = config[Event] })
		end
	end
	return List3
end

return {
	isHoldEvent = function(p2): boolean
		-- upvalues: t (copy)
		return t[p2] == true
	end,
	isShown = function(p2): boolean
		local NoPortraitHidesOnTouchOnly = not p2.isLandscape and (not p2.portraitHidesOnTouchOnly or p2.touchEnabled)
		
		return if p2.hasFocusSelection then p2.isSignedIn and (not NoPortraitHidesOnTouchOnly and not p2.isMicroGamepadPreferred) else p2.preferredInput == "Directional" and (p2.isSignedIn and (not NoPortraitHidesOnTouchOnly and not p2.isMicroGamepadPreferred))
	end,
	items = function(p2, p3, p4)
		-- upvalues: gamepadItems (copy), keyboardItems (copy)
		local IsDirectional = p3 == "Directional"
		
		if IsDirectional and p4 then
			return { back = nil, right = {} }
		end
		local Back = nil
		local List = {}
		
		for _, value in if IsDirectional then gamepadItems(p2) else keyboardItems(p2) do
			if value.event == "NavigateBack" then
				Back = value
			else
				table.insert(List, value)
			end
		end
		local List1 = {}
		local v1 = 1
		local Smallest: number = if IsDirectional then math.min(#List, 4) else #List
		for i = v1, Smallest do
			if IsDirectional then
				table.insert(List1, 1, List[i])
			else
				table.insert(List1, List[i])
			end
		end
		return { back = Back, right = List1 }
	end,
	pressInputState = function(p5)
		-- upvalues: t (copy)
		return if t[p5] then Enum.UserInputState.Begin else Enum.UserInputState.End
	end
}