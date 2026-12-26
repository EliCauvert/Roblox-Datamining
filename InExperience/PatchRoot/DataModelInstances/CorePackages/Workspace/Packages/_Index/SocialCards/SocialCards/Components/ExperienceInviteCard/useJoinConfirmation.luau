-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script.Parent
local ReactModule = require(Parent:FindFirstAncestor("SocialCards").Parent.React)
local _ = require(Parent.InviteTypes)
local JoinConfirmationDialogModule = require(Parent.JoinConfirmationDialog)
local WillLeaveCurrentExperienceModule = require(Parent.willLeaveCurrentExperience)

return function(Callback, p1)
	-- upvalues: ReactModule (copy), WillLeaveCurrentExperienceModule (copy), JoinConfirmationDialogModule (copy)
	local Text: string = `{p1.universeId}:{p1.actorId}`
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseRefResult = ReactModule.useRef(false)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), UseStateResult2 (copy), Text (copy)
		UseRefResult.current = false
		UseStateResult2(Text)
	end, { Text })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(nil)
	end, {})
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), Callback (copy), UseStateResult2 (copy)
		if not UseRefResult.current and Callback ~= nil then
			UseRefResult.current = true
			UseStateResult2(nil)
			Callback()
		end
	end, { Callback })
	ReactModule.useEffect(function()
		-- upvalues: Callback (copy), UseStateResult2 (copy)
		if Callback == nil then
			UseStateResult2(nil)
		end
	end, { Callback })
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(nil)
	end, { Text })
	
	return if Callback == nil or not WillLeaveCurrentExperienceModule() then { dialog = nil, onJoin = Callback } else {
		onJoin = UseResult,
		dialog = if UseStateResult == Text then ReactModule.createElement(JoinConfirmationDialogModule, {
			isSameExperience = string.format("%d", game.GameId) == p1.universeId,
			onConfirm = UseResult2,
			onCancel = UseResult1
		}) else nil
	}
end