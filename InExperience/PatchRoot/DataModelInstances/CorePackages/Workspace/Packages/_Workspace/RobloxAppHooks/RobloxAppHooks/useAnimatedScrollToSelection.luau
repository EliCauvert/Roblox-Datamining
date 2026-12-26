-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.0ms ]]

local Parent = script:FindFirstAncestor("RobloxAppHooks").Parent
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local UserScrollInputModule = require(script.Parent.userScrollInput)
local FFlagFriendsDeepLinkScrollToCandidates = require(Parent.SharedFlags).FFlagFriendsDeepLinkScrollToCandidates
local Config = { dampingRatio = 1, frequency = 3 }

local function calculateTargetScrollOffset(Frame: Frame, Frame1: Frame, ScrollingDirection, p1, p2): number --[[ Line: 14 | Recovered 2 calls inlined by the compiler ]]
	local NewX = if ScrollingDirection == Enum.ScrollingDirection.X then Frame.CanvasPosition.X + (Frame1.AbsolutePosition.X - Frame.AbsolutePosition.X) else Frame.CanvasPosition.Y + (Frame1.AbsolutePosition.Y - Frame.AbsolutePosition.Y)
	
	return if NewX < p2 then 0 else math.max(NewX - p1, 0)
end

return function(ScrollingDirection, p1, p2, p3)
	-- upvalues: Config (copy), FFlagFriendsDeepLinkScrollToCandidates (copy), ReactModule (copy), ReactOtterModule (copy), UserScrollInputModule (copy), calculateTargetScrollOffset (copy)
	local p4 = p1 or 0
	local p5 = p2 or 0
	local Config1 = if p3 then p3 else Config
	local UseRefResult = if FFlagFriendsDeepLinkScrollToCandidates then ReactModule.useRef(nil) else nil
	local UseResult = if FFlagFriendsDeepLinkScrollToCandidates then ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy)
		if UseRefResult.current then
			UseRefResult.current()
		end
	end, {}) else nil
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(0, UseResult)
	
	if FFlagFriendsDeepLinkScrollToCandidates then
		ReactModule.useEffect(function()
			-- upvalues: UseResult (copy)
			return UseResult
		end, { UseResult })
	end
	local UseResult1 = ReactModule.useCallback(function(Frame, p6, _, Frame1)
		-- upvalues: ScrollingDirection (copy), p4 (copy), p5 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), Config1 (copy), calculateTargetScrollOffset (upval)
		if p6 then return end
		if Frame1 and Frame1:IsDescendantOf(Frame) then
			UseAnimatedBindingResult2(ReactOtterModule.spring(calculateTargetScrollOffset(Frame, Frame1, ScrollingDirection, p4, p5), Config1))
		end
	end, { p4, ScrollingDirection, p5, Config1 })
	local UseResult2 = if FFlagFriendsDeepLinkScrollToCandidates then ReactModule.useCallback(function(ScrollFrame, Frame, p6)
		-- upvalues: ScrollingDirection (copy), p4 (copy), p5 (copy), UseResult (copy), UseAnimatedBindingResult (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), Config1 (copy), UserScrollInputModule (upval), UseRefResult (copy), calculateTargetScrollOffset (upval)
		local function getAxis(CanvasPosition) --[[ Line: 90 | Recovered 6 calls inlined by the compiler ]]
			-- upvalues: ScrollingDirection (upval)
			return if ScrollingDirection == Enum.ScrollingDirection.X then CanvasPosition.X else CanvasPosition.Y
		end
		
		
		local TargetScrollOffset: number = calculateTargetScrollOffset(ScrollFrame, Frame, ScrollingDirection, p4, p5)
		local AbsoluteCanvasSize = ScrollFrame.AbsoluteCanvasSize
		local AbsoluteWindowSize = ScrollFrame.AbsoluteWindowSize
		local ClampedTargetScrollOffset = math.clamp(TargetScrollOffset, 0, (math.max(getAxis(AbsoluteCanvasSize) - getAxis(AbsoluteWindowSize), 0)))
		UseResult()
		local CanvasPosition = ScrollFrame.CanvasPosition
		
		if math.abs(UseAnimatedBindingResult:getValue() - getAxis(CanvasPosition)) > 1 then
			UseAnimatedBindingResult2(ReactOtterModule.instant(ClampedTargetScrollOffset))
		else
			UseAnimatedBindingResult2(ReactOtterModule.spring(ClampedTargetScrollOffset, p6 or Config1))
			
			local function interrupt()
				-- upvalues: UseResult (upval), UseAnimatedBindingResult2 (upval), ReactOtterModule (upval), ScrollFrame (copy), ScrollingDirection (upval), getAxis (copy)
				UseResult()
				local CanvasPosition = ScrollFrame.CanvasPosition
				UseAnimatedBindingResult2(ReactOtterModule.instant(getAxis(CanvasPosition)))
			end
			
			local UserInputService = game:GetService("UserInputService")
			local Connections = {
				UserInputService.InputBegan:Connect(function(Input)
					-- upvalues: UserScrollInputModule (upval), UseResult (upval), UseAnimatedBindingResult2 (upval), ReactOtterModule (upval), ScrollFrame (copy), ScrollingDirection (upval), getAxis (copy)
					if UserScrollInputModule.isUserInput(Input) then
						UseResult()
						local CanvasPosition = ScrollFrame.CanvasPosition
						UseAnimatedBindingResult2(ReactOtterModule.instant(getAxis(CanvasPosition)))
					end
				end),
				UserInputService.InputChanged:Connect(function(Input)
					-- upvalues: UserScrollInputModule (upval), UseResult (upval), UseAnimatedBindingResult2 (upval), ReactOtterModule (upval), ScrollFrame (copy), ScrollingDirection (upval), getAxis (copy)
					if UserScrollInputModule.isUserScroll(Input) then
						UseResult()
						local CanvasPosition = ScrollFrame.CanvasPosition
						UseAnimatedBindingResult2(ReactOtterModule.instant(getAxis(CanvasPosition)))
					end
				end)
			}
			
			function UseRefResult.current()
				-- upvalues: UseRefResult (upval), Connections (copy)
				UseRefResult.current = nil
				
				for _, Connection in Connections do
					Connection:Disconnect()
				end
			end
		end
	end, {
		p4, ScrollingDirection, p5, Config1, UseAnimatedBindingResult, UseResult
	}) else nil
	
	return ReactModule.useMemo(function()
		-- upvalues: UseAnimatedBindingResult (copy), ScrollingDirection (copy)
		return UseAnimatedBindingResult:map(function(X): Vector2
			-- upvalues: ScrollingDirection (upval)
			return if ScrollingDirection == Enum.ScrollingDirection.X then Vector2.new(X, 0) else Vector2.new(0, X)
		end)
	end, { ScrollingDirection }), UseResult1, UseResult2
end