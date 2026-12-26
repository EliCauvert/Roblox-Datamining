-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("GameDetail").Parent
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local Config = { frequency = 3, dampingRatio = 1 }

return function()
	-- upvalues: ReactModule (copy), ReactOtterModule (copy), Config (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(true)
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(0, function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(false)
	end)
	
	return {
		onLoaded = ReactModule.useCallback(function(AssetFetchStatus)
			-- upvalues: UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), Config (upval)
			if AssetFetchStatus == Enum.AssetFetchStatus.Success then
				UseAnimatedBindingResult2((ReactOtterModule.spring(1, Config)))
			end
		end, {}),
		skeletonVisible = UseStateResult,
		overlayTransparency = UseAnimatedBindingResult
	}
end