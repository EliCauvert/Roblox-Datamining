-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("SocialBlockingModal").Parent
local ReactModule = require(Parent.React)
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local SetCurrentToastMessageFunction = require(Parent.ToastRodux).Actions.SetCurrentToastMessage

return function()
	-- upvalues: UseDispatchFunction (copy), UseLocalizationFunction (copy), ReactModule (copy), SetCurrentToastMessageFunction (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseLocalizationResult = UseLocalizationFunction({
		somethingIsWrongToast = "Feature.Toast.NetworkingError.SomethingIsWrong",
		blockLimitReachedToast = "Feature.Profile.Message.BlockError",
		blocktargetAlreadyBlockedToast = "Feature.Friends.Error.TargetAlreadyBlockedError"
	})
	
	return ReactModule.useCallback(function(p1)
		-- upvalues: UseDispatchResult (copy), SetCurrentToastMessageFunction (upval), UseLocalizationResult (copy)
		local Number = p1 and p1.Body and tonumber(p1.Body) or nil
		
		if Number == 1 then
			UseDispatchResult(SetCurrentToastMessageFunction({
				isLocalized = true,
				toastMessage = UseLocalizationResult.blocktargetAlreadyBlockedToast
			}))
			
			return
		end
		if Number == 2 then
			UseDispatchResult(SetCurrentToastMessageFunction({
				isLocalized = true,
				toastMessage = UseLocalizationResult.blockLimitReachedToast
			}))
		else
			UseDispatchResult(SetCurrentToastMessageFunction({
				isLocalized = true,
				toastMessage = UseLocalizationResult.somethingIsWrongToast
			}))
		end
	end, { UseDispatchResult, UseLocalizationResult })
end