-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script:FindFirstAncestor("InterventionShared").Parent
local ReactModule = require(Parent.React)
local UseEffectFunction = ReactModule.useEffect
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local SetTimeoutFunction = LuauPolyfillModule.setTimeout
local ClearTimeoutFunction = LuauPolyfillModule.clearTimeout
local SnackbarDeprecated = require(Parent.Foundation).Snackbar_DEPRECATED
local GenericInterventionSnackbarAutoDismissDelaySeconds = game:DefineFastInt("GenericInterventionSnackbarAutoDismissDelaySeconds", 4)

return ReactModule.memo(function(p1)
	-- upvalues: UseEffectFunction (copy), GenericInterventionSnackbarAutoDismissDelaySeconds (copy), SetTimeoutFunction (copy), ClearTimeoutFunction (copy), ReactModule (copy), SnackbarDeprecated (copy)
	UseEffectFunction(function()
		-- upvalues: p1 (copy), GenericInterventionSnackbarAutoDismissDelaySeconds (upval), SetTimeoutFunction (upval), ClearTimeoutFunction (upval)
		local SetTimeoutResult = nil
		SetTimeoutResult = SetTimeoutFunction(function()
			-- upvalues: p1 (upval)
			p1.onDismiss()
		end, (p1.autoDismissDelaySeconds or GenericInterventionSnackbarAutoDismissDelaySeconds) * 1000)
		
		return function()
			-- upvalues: SetTimeoutResult (ref), ClearTimeoutFunction (upval)
			if SetTimeoutResult then
				ClearTimeoutFunction(SetTimeoutResult)
			end
		end
	end, { p1.onDismiss, p1.autoDismissDelaySeconds })
	
	return (ReactModule.createElement(SnackbarDeprecated, {
		title = p1.titleText,
		icon = p1.iconName,
		Position = UDim2.new(0.5, 0, 0, 0),
		AnchorPoint = Vector2.new(0.5, 0)
	}))
end)