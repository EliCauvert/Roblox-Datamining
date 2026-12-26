-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("FriendsCalling").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local GetCallEndedMessageModule = require(script.Parent.getCallEndedMessage)
local SnackbarDeprecated = FoundationModule.Snackbar_DEPRECATED
local UseTokensFunction = FoundationModule.Hooks.useTokens

return function(p1)
	-- upvalues: UseTokensFunction (copy), GetCallEndedMessageModule (copy), ReactModule (copy), SnackbarDeprecated (copy)
	local UseTokensResult = UseTokensFunction()
	local CallEndedMessageModule = GetCallEndedMessageModule(p1.endReason)
	
	if CallEndedMessageModule == nil then
		return nil
	else
		return ReactModule.createElement(SnackbarDeprecated, {
			AnchorPoint = Vector2.new(0.5, 1),
			Position = UDim2.new(0.5, 0, 1, -math.max(20, UseTokensResult.Padding.XLarge)),
			testId = p1.testId or "friends-calling-call-ended-snackbar",
			title = CallEndedMessageModule
		})
	end
end