-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local GetTrustedFriendActionModule = require(script.Parent.getTrustedFriendAction)

return function(p1)
	-- upvalues: ReactModule (copy), UseLocalizationFunction (copy), GetTrustedFriendActionModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(0)
	local UseLocalizationResult = UseLocalizationFunction({
		addTrustedFriendText = "Feature.Friends.TrustedFriend.Label.AddTrustedFriend",
		acceptTrustedFriendText = "Feature.Friends.TrustedFriend.AcceptTrustedRequest",
		removeTrustedFriendText = "Feature.Friends.TrustedFriend.Action.RemoveTrustedFriend",
		removeTrustedFriendToastText = "Feature.Friends.TrustedFriend.Toast.TrustedFriendRemoved"
	})
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_1 (copy)
		UseStateResult2_1(function(A: number): number
			return A + 1
		end)
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseStateResult2 (copy), GetTrustedFriendActionModule (upval)
		if p1 == "" then
			UseStateResult2(nil)
			
			return
		end
		local Flag = true
		UseStateResult2(nil)
		GetTrustedFriendActionModule(p1):andThen(function(Result)
			-- upvalues: Flag (ref), UseStateResult2 (upval)
			if Flag then
				UseStateResult2(Result)
			end
		end):catch(function()
			-- upvalues: Flag (ref), UseStateResult2 (upval)
			if Flag then
				UseStateResult2(nil)
			end
		end)
		
		return function()
			-- upvalues: Flag (ref)
			Flag = false
		end
	end, { p1, UseStateResult1 })
	local ActionType = if UseStateResult == nil then nil else UseStateResult.actionType
	
	return {
		action = UseStateResult,
		actionText = if ActionType == "RemoveTrustedConnection" then UseLocalizationResult.removeTrustedFriendText elseif ActionType == "AddIncomingTrustedConnection" then UseLocalizationResult.acceptTrustedFriendText elseif ActionType == "AddTrustedConnection" then UseLocalizationResult.addTrustedFriendText else nil,
		toastText = UseLocalizationResult.removeTrustedFriendToastText,
		refetch = UseResult
	}
end