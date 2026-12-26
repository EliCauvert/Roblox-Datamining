-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("Responsive").Parent
local ReactModule = require(Parent.React)
local RoactServiceTagsModule = require(Parent.RoactServiceTags)
local UseRoactServiceFunction = require(Parent.RobloxAppHooks).useRoactService

return function()
	-- upvalues: UseRoactServiceFunction (copy), RoactServiceTagsModule (copy), ReactModule (copy)
	local UseRoactServiceResult = UseRoactServiceFunction(RoactServiceTagsModule.AppUserGameSettings)
	local UseStateResult, UseStateResult2 = ReactModule.useState(UseRoactServiceResult:InFullScreen())
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy), UseRoactServiceResult (copy)
		UseStateResult2(UseRoactServiceResult:InFullScreen())
		local FullscreenChangedConnection = UseRoactServiceResult.FullscreenChanged:Connect(function(IsFullscreen)
			-- upvalues: UseStateResult2 (upval)
			UseStateResult2(IsFullscreen)
		end)
		
		return function()
			-- upvalues: FullscreenChangedConnection (copy)
			FullscreenChangedConnection:Disconnect()
		end
	end, {})
	
	return UseStateResult
end