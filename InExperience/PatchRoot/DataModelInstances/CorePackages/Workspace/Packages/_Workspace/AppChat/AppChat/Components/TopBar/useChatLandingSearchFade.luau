-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local UserInputService = game:GetService("UserInputService")
local FoundationModule = require(Parent.Foundation)
local MotionModule = require(Parent.Motion)
local ReactModule = require(Parent.React)
local FIntAppChatSearchFadeMillisecondsModule = require(AppChat.Flags.FIntAppChatSearchFadeMilliseconds)

return function(p1)
	-- upvalues: FoundationModule (copy), MotionModule (copy), ReactModule (copy), UserInputService (copy), FIntAppChatSearchFadeMillisecondsModule (copy)
	local ReducedMotion = FoundationModule.Hooks.usePreferences().reducedMotion
	local UseMotionResult, UseMotionResult2 = MotionModule.useMotion({ progress = if p1 then 1 else 0 })
	local UseStateResult, UseStateResult2 = ReactModule.useState(p1)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(not p1)
	local UseRefResult = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseStateResult (copy), UseRefResult (copy), UserInputService (upval)
		if p1 or not UseStateResult then return end
		local function releaseIfInsideSearchLayer(TextboxFocused) --[[ Line: 41 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: UseRefResult (upval)
			local Current = UseRefResult.current
			
			if Current ~= nil and TextboxFocused ~= nil and TextboxFocused:IsDescendantOf(Current) then
				TextboxFocused:ReleaseFocus()
			end
		end
		
		local FocusedTextBox = UserInputService:GetFocusedTextBox()
		releaseIfInsideSearchLayer(FocusedTextBox)
		local TextBoxFocusedConnection = UserInputService.TextBoxFocused:Connect(releaseIfInsideSearchLayer)
		
		return function()
			-- upvalues: TextBoxFocusedConnection (copy)
			TextBoxFocusedConnection:Disconnect()
		end
	end, { p1, UseStateResult })
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseStateResult2 (copy), UseStateResult2_1 (copy), UseMotionResult2 (copy), MotionModule (upval), ReducedMotion (copy), FIntAppChatSearchFadeMillisecondsModule (upval)
		local Flag = false
		
		if p1 then
			UseStateResult2(true)
		else
			UseStateResult2_1(true)
		end
		UseMotionResult2(MotionModule.createState({ progress = if p1 then 1 else 0 }, {
			default = MotionModule.transition({
				duration = if ReducedMotion then 0 else FIntAppChatSearchFadeMillisecondsModule / 1000,
				easingStyle = Enum.EasingStyle.Quad
			})
		}), {
			onAnimationComplete = function(Enabled)
				-- upvalues: Flag (ref), p1 (upval), UseStateResult2_1 (upval), UseStateResult2 (upval)
				if Flag or Enabled ~= true then return end
				if p1 then
					UseStateResult2_1(false)
				else
					UseStateResult2(false)
				end
			end
		})
		
		return function()
			-- upvalues: Flag (ref)
			Flag = true
		end
	end, { UseMotionResult2, p1, ReducedMotion })
	
	return {
		fadeProgress = UseMotionResult.progress,
		isSearchLayerRendered = UseStateResult,
		isDefaultLayerRendered = UseStateResult1,
		searchLayerRef = UseRefResult
	}
end