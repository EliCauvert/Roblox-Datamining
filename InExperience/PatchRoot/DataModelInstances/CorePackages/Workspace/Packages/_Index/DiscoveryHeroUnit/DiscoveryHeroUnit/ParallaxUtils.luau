-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local ReactModule = require(script:FindFirstAncestor("DiscoveryHeroUnit").Parent.React)

local function customEasing(ClampedValue: number, Scale, Scale1, Scale2, Scale3) --[[ Line: 99 | Recovered 2 calls inlined by the compiler ]]
	return (1 - ClampedValue) ^ 3 * Scale + 3 * (1 - ClampedValue) ^ 2 * ClampedValue * Scale1 + 3 * (1 - ClampedValue) * ClampedValue ^ 2 * Scale2 + ClampedValue ^ 3 * Scale3
end

return {
	useNormalizedVerticalProgress = function(p1, p2)
		-- upvalues: ReactModule (copy)
		local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(-1)
		ReactModule.useEffect(function()
			-- upvalues: p1 (copy), p2 (copy), UseBindingResult2 (copy)
			local Connections = {}
			
			if p1 and p1.current and p2.current then
				local Current = p2.current
				local Current1 = p1.current
				local Y = Current1.AbsolutePosition.Y
				local Y1 = Current1.AbsoluteWindowSize.Y
				
				local function calculateOffset() --[[ Line: 48 | Recovered 3 calls inlined by the compiler ]]
					-- upvalues: Current (copy), Current1 (copy), Y (ref)
					return Current.AbsolutePosition.Y + Current1.CanvasPosition.Y - Y
				end
				
				local Offset = calculateOffset()
				
				local function updateBinding() --[[ Line: 55 | Recovered 1 call inlined by the compiler ]]
					-- upvalues: Y1 (ref), Offset (ref), Current1 (copy), UseBindingResult2 (upval)
					if Y1 ~= 0 then
						UseBindingResult2((Offset - Current1.CanvasPosition.Y) / Y1)
					end
				end
				
				local function updateWindowParams()
					-- upvalues: Y (ref), Current1 (copy), Y1 (ref), Offset (ref), Current (copy), UseBindingResult2 (upval), calculateOffset (copy)
					Y = Current1.AbsolutePosition.Y
					Y1 = Current1.AbsoluteWindowSize.Y
					Offset = calculateOffset()
					
					if Y1 ~= 0 then
						UseBindingResult2((Offset - Current1.CanvasPosition.Y) / Y1)
					end
				end
				
				Y = Current1.AbsolutePosition.Y
				Y1 = Current1.AbsoluteWindowSize.Y
				Offset = calculateOffset()
				updateBinding()
				Connections = {
					Current1:GetPropertyChangedSignal("AbsolutePosition"):Connect(updateWindowParams),
					Current1:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(updateWindowParams),
					Current1:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(updateWindowParams),
					Current1:GetPropertyChangedSignal("CanvasPosition"):Connect(updateBinding)
				}
			end
			return function()
				-- upvalues: Connections (ref)
				for _, Connection in Connections do
					Connection:Disconnect()
				end
			end
		end, { p2, p1 })
		
		return UseBindingResult
	end,
	getYPositionOffsetForMotion = function(Value: number, Scale, Scale1, Scale2)
		-- upvalues: customEasing (copy)
		local ClampedValue = math.clamp(Value, -1, 1)
		
		if ClampedValue >= 0 then
			local CustomEasingResult: number = customEasing(ClampedValue, 0, 0.3, 0.6, 1)
			
			return Scale1 * CustomEasingResult + Scale2 * (1 - CustomEasingResult)
		else
			local Negated = -ClampedValue
			local CustomEasingResult: number = customEasing(Negated, 0, 0.3, 0.6, 1)
			
			return Scale * CustomEasingResult + Scale2 * (1 - CustomEasingResult)
		end
	end,
	getNormalizedTopPosition = function(ScrollFrame, Frame)
		if Frame and ScrollFrame then
			local Y = ScrollFrame.AbsoluteWindowSize.Y
			local YDelta = Frame.AbsolutePosition.Y + ScrollFrame.CanvasPosition.Y - ScrollFrame.AbsolutePosition.Y - ScrollFrame.CanvasPosition.Y
			
			return if Y == 0 then nil else YDelta / Y
		else
			return nil
		end
	end
}