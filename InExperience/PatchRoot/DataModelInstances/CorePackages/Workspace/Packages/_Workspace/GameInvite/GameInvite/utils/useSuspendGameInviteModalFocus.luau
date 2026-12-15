local GameInvite = script:FindFirstAncestor("GameInvite")
local ReactModule = require(GameInvite.Parent.React)
local GameInviteModalFocusContextModule = require(GameInvite.Context.GameInviteModalFocusContext)

return function(p1)
	-- upvalues: ReactModule (copy), GameInviteModalFocusContextModule (copy)
	local UseContextResult = ReactModule.useContext(GameInviteModalFocusContextModule)
	ReactModule.useEffect(function()
		-- upvalues: UseContextResult (copy), p1 (copy)
		return if UseContextResult and p1 then UseContextResult() else nil
	end, { UseContextResult, p1 })
end