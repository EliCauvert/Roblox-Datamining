-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local TweenService = game:GetService("TweenService")
local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local ReactModule = require(Parent.React)
local UsePreferencesFunction = require(Parent.Foundation).Hooks.usePreferences
local _TweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

return function(p1, YOffset, Current)
	-- upvalues: UsePreferencesFunction (copy), ReactModule (copy), TweenService (copy), _TweenInfo (copy)
	local ReducedMotion = UsePreferencesFunction().reducedMotion
	local UseRefResult = ReactModule.useRef(Current)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), YOffset (copy), UseRefResult (copy), Current (copy), ReducedMotion (copy), TweenService (upval), _TweenInfo (upval)
		local Current1 = p1.current
		
		if Current1 == nil then return end
		local _UDim2 = UDim2.fromOffset(0, YOffset)
		local NoReducedMotion: boolean = UseRefResult.current ~= Current and not ReducedMotion
		UseRefResult.current = Current
		
		if not NoReducedMotion then
			Current1.Position = _UDim2
			
			return
		end
		local Tween = TweenService:Create(Current1, _TweenInfo, { Position = _UDim2 })
		Tween:Play()
		
		return function()
			-- upvalues: Tween (copy)
			Tween:Cancel()
		end
	end, { p1, YOffset, Current, ReducedMotion })
end