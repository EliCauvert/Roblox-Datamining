-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local UseCallbackFunction = ReactModule.useCallback
local UseEffectOnMountFunction = require(Parent.RoactUtils).Hooks.useEffectOnMount
local LearnMorePartialModalContainerModule = require(script.Parent.LearnMorePartialModalContainer)
local LoggerModule = require(script.Parent.Logger)
local T = {}

return function(p1)
	-- upvalues: CryoModule (copy), T (copy), UseEffectOnMountFunction (copy), LoggerModule (copy), UseCallbackFunction (copy), ReactModule (copy), LearnMorePartialModalContainerModule (copy)
	local Navigation = CryoModule.Dictionary.union(T, p1).navigation
	assert(type(Navigation) ~= "nil", "LearnMorePartialModalScreen should be wrapped with React Navigation")
	local ConversationIdParam = Navigation and (Navigation.getParam and Navigation.getParam("conversationId", nil))
	UseEffectOnMountFunction(function()
		-- upvalues: LoggerModule (upval)
		LoggerModule:info("LearnMorePartialModalScreen mounted")
	end)
	
	return ReactModule.createElement(LearnMorePartialModalContainerModule, {
		conversationId = ConversationIdParam,
		onDismissed = UseCallbackFunction(function()
			-- upvalues: Navigation (copy)
			Navigation.goBack()
		end, { Navigation })
	})
end