-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Parent = script:FindFirstAncestor("AppBlox").Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local UseStyleFunction = require(Parent.UIBlox).Core.Style.useStyle
local _ = require(script.Parent.MediaGalleryTypes)
local Config = {
	zIndex = 1,
	overlayTransparency = 0.5,
	animationConfig = { dampingRatio = 1, frequency = 6.666666666666667 }
}

return function(p1)
	-- upvalues: CryoModule (copy), Config (copy), UseStyleFunction (copy), ReactModule (copy), ReactOtterModule (copy)
	local JoinResult = CryoModule.Dictionary.join(Config, p1)
	local CountItems = #JoinResult.items
	local UseStyleResult = UseStyleFunction()
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: JoinResult (copy)
		if JoinResult.crossAnim.isCrossFade then
			JoinResult.crossAnim.setCrossFade(false)
			JoinResult.crossAnim.setCurrentIndex(JoinResult.crossAnim.nextIndex)
		end
	end, {
		JoinResult.crossAnim.isCrossFade,
		JoinResult.crossAnim.nextIndex,
		JoinResult.crossAnim.setCrossFade,
		JoinResult.crossAnim.setCurrentIndex
	})
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(0, UseResult)
	ReactModule.useEffect(function()
		-- upvalues: CountItems (copy), JoinResult (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval)
		if CountItems < 2 then return end
		if JoinResult.crossAnim.isCrossFade then
			UseAnimatedBindingResult2(ReactOtterModule.spring(1, JoinResult.animationConfig))
		else
			UseAnimatedBindingResult2((ReactOtterModule.instant(0)))
		end
	end, {
		JoinResult.crossAnim.isCrossFade,
		JoinResult.crossAnim.nextIndex,
		JoinResult.animationConfig
	})
	
	return ReactModule.createElement("ImageLabel", {
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		ZIndex = JoinResult.zIndex,
		Image = JoinResult.items[JoinResult.crossAnim.currentIndex].imageId,
		ScaleType = Enum.ScaleType.Crop,
		ImageTransparency = UseAnimatedBindingResult
	}, {
		NextImage = if CountItems >= 2 then ReactModule.createElement("ImageLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(0, 0),
			Size = UDim2.fromScale(1, 1),
			Image = JoinResult.items[JoinResult.crossAnim.nextIndex].imageId,
			ScaleType = Enum.ScaleType.Crop,
			ImageTransparency = UseAnimatedBindingResult:map(function(A: number): number
				return 1 - A
			end)
		}) else nil,
		Overlay = ReactModule.createElement("Frame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = JoinResult.overlayTransparency,
			BackgroundColor3 = UseStyleResult.Theme.Overlay.Color
		})
	})
end