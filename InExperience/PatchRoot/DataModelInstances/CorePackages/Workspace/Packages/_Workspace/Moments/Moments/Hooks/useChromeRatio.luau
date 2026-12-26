-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local SignalsModule = require(Parent.Signals)
local GetImmersiveChromeStoreModule = require(Moments.Stores.GetImmersiveChromeStore)
local Config = {
	dampingRatio = 1,
	frequency = 3,
	restingVelocityLimit = 0.1,
	restingPositionLimit = 0.1
}

return function()
	-- upvalues: GetImmersiveChromeStoreModule (copy), ReactOtterModule (copy), ReactModule (copy), SignalsModule (copy), Config (copy)
	local ImmersiveChromeStoreModule = GetImmersiveChromeStoreModule(false)
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(1)
	ReactModule.useEffect(function()
		-- upvalues: SignalsModule (upval), ImmersiveChromeStoreModule (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), Config (upval)
		return (SignalsModule.createEffect(function(p1)
			-- upvalues: ImmersiveChromeStoreModule (upval), UseAnimatedBindingResult2 (upval), ReactOtterModule (upval), Config (upval)
			UseAnimatedBindingResult2((ReactOtterModule.spring(if ImmersiveChromeStoreModule.getChromeVisible(p1) then 1 else 0, Config)))
		end))
	end, { ImmersiveChromeStoreModule })
	
	return UseAnimatedBindingResult
end