local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local PartyStatesInChat = require(Parent.Squads).PartyStatesInChat
local UseIsScreenFocusedModule = require(AppChat.Hooks.useIsScreenFocused)

local function _(p1)
	local Parent = if p1 == nil then nil else p1.Parent
	
	return if Parent == nil then nil else Parent:FindFirstChildWhichIsA("GuiObject")
end

return function()
	-- upvalues: ReactModule (copy), UseIsScreenFocusedModule (copy), PartyStatesInChat (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseIsScreenFocusedModuleResult = UseIsScreenFocusedModule()
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult1 (copy), UseRefResult (copy)
		local Current = UseRefResult.current
		local Parent = if Current == nil then nil else Current.Parent
		UseRefResult1.current = if Parent == nil then nil else Parent:FindFirstChildWhichIsA("GuiObject")
	end, {})
	PartyStatesInChat.useLogExposure(UseIsScreenFocusedModuleResult, UseRefResult1)
	
	return ReactModule.createElement("Folder", { ref = UseRefResult })
end