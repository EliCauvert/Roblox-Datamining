local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local ReactModule = require(AvatarWorkshop.Parent.React)
local DialogPreviewClaimsModule = require(AvatarWorkshop.Utils.dialogPreviewClaims)

return function()
	-- upvalues: ReactModule (copy), DialogPreviewClaimsModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(DialogPreviewClaimsModule.isClaimed())
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy), DialogPreviewClaimsModule (upval)
		local function sync()
			-- upvalues: UseStateResult2 (upval), DialogPreviewClaimsModule (upval)
			UseStateResult2(DialogPreviewClaimsModule.isClaimed())
		end
		
		UseStateResult2(DialogPreviewClaimsModule.isClaimed())
		
		return DialogPreviewClaimsModule.subscribe(sync)
	end, {})
	
	return UseStateResult
end