-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local ReactModule = require(script:FindFirstAncestor("VirtualEvents").Parent.React)
local TweenService = game:GetService("TweenService")
local Data = {
	linear = Enum.EasingStyle.Linear,
	quadratic = Enum.EasingStyle.Quad,
	cubic = Enum.EasingStyle.Cubic
}

local function stopTween(UseRefResult) --[[ Line: 32 | Recovered 2 calls inlined by the compiler ]]
	if UseRefResult.current then
		UseRefResult.current:Cancel()
		UseRefResult.current = nil
	end
end

local function isApproximatelyEqual(Current, Current1): boolean --[[ Line: 40 | Recovered 2 calls inlined by the compiler ]]
	return math.abs(Current - Current1) < 0.001
end

return function(p1)
	-- upvalues: ReactModule (copy), Data (copy), TweenService (copy), stopTween (copy), isApproximatelyEqual (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseRefResult1 (copy), Data (upval), UseRefResult (copy), TweenService (upval), stopTween (upval), isApproximatelyEqual (upval)
		local StartOffset = p1.startOffset
		local EndOffset = p1.endOffset or 0
		local Duration = p1.duration or 0.2
		local EasingStyle = p1.easingStyle or "quadratic"
		
		if isApproximatelyEqual(StartOffset, EndOffset) then return end
		local NumValue = Instance.new("NumberValue")
		NumValue.Value = StartOffset
		UseRefResult1.current = StartOffset
		local _TweenInfo = TweenInfo.new(Duration, Data[EasingStyle] or Data.quadratic, Enum.EasingDirection.Out)
		stopTween(UseRefResult)
		UseRefResult.current = TweenService:Create(NumValue, _TweenInfo, { Value = EndOffset })
		local Connection = NumValue:GetPropertyChangedSignal("Value"):Connect(function()
			-- upvalues: NumValue (copy), UseRefResult1 (upval), p1 (upval), isApproximatelyEqual (upval)
			local Value = NumValue.Value
			
			if UseRefResult1.current == nil or not isApproximatelyEqual(Value, UseRefResult1.current) then
				UseRefResult1.current = Value
				p1.setAnimationOffset(Value)
			end
		end)
		
		if UseRefResult.current then
			UseRefResult.current.Completed:Connect(function()
				-- upvalues: Connection (copy), NumValue (copy), UseRefResult (upval), UseRefResult1 (upval)
				Connection:Disconnect()
				NumValue:Destroy()
				UseRefResult.current = nil
				UseRefResult1.current = nil
			end)
			UseRefResult.current:Play()
		end
		return function()
			-- upvalues: Connection (copy), UseRefResult (upval), NumValue (copy), UseRefResult1 (upval), stopTween (upval)
			Connection:Disconnect()
			stopTween(UseRefResult)
			NumValue:Destroy()
			UseRefResult1.current = nil
		end
	end, {
		p1.startOffset,
		p1.endOffset,
		p1.duration,
		p1.easingStyle,
		p1.setAnimationOffset
	})
end