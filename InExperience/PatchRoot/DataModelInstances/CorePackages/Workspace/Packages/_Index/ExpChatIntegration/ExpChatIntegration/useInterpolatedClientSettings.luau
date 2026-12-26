-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("ExpChatIntegration").Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(script.Parent.ChatPlatformContext)
local UseChatPlatformModule = require(script.Parent.useChatPlatform)

return function(p1)
	-- upvalues: UseChatPlatformModule (copy), SignalsReactModule (copy), ReactModule (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(UseChatPlatformModule().getInterpolators)
	local GetBackgroundColorFunction = UseSignalStateResult.getBackgroundColor
	local GetBackgroundTransparencyFunction = UseSignalStateResult.getBackgroundTransparency
	local UseStateResult, UseStateResult2 = ReactModule.useState({
		BackgroundColor3 = GetBackgroundColorFunction(p1),
		BackgroundTransparency = GetBackgroundTransparencyFunction(p1)
	})
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy), GetBackgroundColorFunction (copy), p1 (copy), GetBackgroundTransparencyFunction (copy)
		UseStateResult2({
			BackgroundColor3 = GetBackgroundColorFunction(p1),
			BackgroundTransparency = GetBackgroundTransparencyFunction(p1)
		})
	end, {
		p1,
		GetBackgroundColorFunction,
		GetBackgroundTransparencyFunction
	})
	
	return UseStateResult
end