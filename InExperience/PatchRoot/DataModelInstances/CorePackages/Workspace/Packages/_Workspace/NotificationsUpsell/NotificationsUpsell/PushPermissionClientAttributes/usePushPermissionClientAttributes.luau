-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ReactModule = require(script:FindFirstAncestor("NotificationsUpsell").Parent.React)
local BuildPushPermissionClientAttributesModule = require(script.Parent.buildPushPermissionClientAttributes)

return function()
	-- upvalues: ReactModule (copy), BuildPushPermissionClientAttributesModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	ReactModule.useEffect(function()
		-- upvalues: BuildPushPermissionClientAttributesModule (upval), UseStateResult2 (copy)
		local Flag = true
		BuildPushPermissionClientAttributesModule.build():andThen(function(Result)
			-- upvalues: Flag (ref), UseStateResult2 (upval)
			if Flag then
				UseStateResult2(Result)
			end
		end)
		
		return function()
			-- upvalues: Flag (ref)
			Flag = false
		end
	end, {})
	
	return UseStateResult
end