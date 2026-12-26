-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.4ms ]]

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local RunService = game:GetService("RunService")
local Parent = AvatarExperienceCommon.Parent
local OtterModule = require(Parent.Otter)
local ReactModule = require(Parent.React)
local ConstantsModule = require(AvatarExperienceCommon.Constants)
local Config = { dampingRatio = 1, frequency = 3.5 }

return function(p1)
	-- upvalues: ReactModule (copy), OtterModule (copy), ConstantsModule (copy), Config (copy), RunService (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = ReactModule.useRef(0)
	
	if p1.defaultUseProps then
		if p1.defaultUseProps.buttonRefs ~= nil then
			if p1.defaultUseProps.buttonWidth ~= nil then
				error("Cannot set both buttonWidth and buttonRefs")
			end
			if p1.defaultUseProps.numButtons ~= nil then
				error("Cannot set both numButtons and buttonRefs")
			end
		end
		if p1.defaultUseProps.buttonWidth ~= nil and p1.defaultUseProps.numButtons == nil then
			error("If setting buttonWidth must also set numButtons")
		end
		if p1.defaultUseProps.buttonWidth == nil and p1.defaultUseProps.numButtons ~= nil then
			error("If setting numButtons must also set buttonWidth")
		end
		if p1.defaultUseProps.buttonRefs == nil and p1.defaultUseProps.buttonWidth == nil and p1.defaultUseProps.numButtons == nil then
			error("Must set either buttonRefs or (buttonWidth and numButtons)")
		end
	end
	local function disconnectHoldConn() --[[ Line: 79 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: UseRefResult (copy)
		if UseRefResult.current then
			UseRefResult.current:Disconnect()
			UseRefResult.current = nil
		end
	end
	
	local function getNewCanvasPosition(X): Vector2 --[[ Line: 86 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: p1 (copy)
		return p1.defaultUseProps.scrollingFrameRef.current.CanvasPosition + Vector2.new(X, 0)
	end
	
	local function setMotor(X)
		-- upvalues: UseRefResult1 (copy), OtterModule (upval), p1 (copy)
		if UseRefResult1.current then
			UseRefResult1.current:destroy()
		end
		UseRefResult1.current = OtterModule.createSingleMotor(X)
		
		if UseRefResult1.current then
			UseRefResult1.current:onStep(function(X)
				-- upvalues: p1 (upval)
				p1.defaultUseProps.updateCanvasPosition(Vector2.new(X, 0))
			end)
			UseRefResult1.current:onComplete(function(X)
				-- upvalues: p1 (upval)
				p1.defaultUseProps.updateCanvasPosition(Vector2.new(X, 0))
			end)
		end
	end
	
	local function getScrollToLocation(IsLeft): number
		-- upvalues: p1 (copy), ConstantsModule (upval)
		local Offsets = {}
		local ButtonRefs = p1.defaultUseProps.buttonRefs
		local ButtonWidth = p1.defaultUseProps.buttonWidth
		local NumButtons = p1.defaultUseProps.numButtons
		
		if ButtonWidth and NumButtons then
			Offsets = table.create(NumButtons, ButtonWidth)
		elseif ButtonRefs then
			for _, ButtonRef in ButtonRefs do
				if ButtonRef and ButtonRef.current then
					local Offset = ButtonRef.current.Size.X.Offset or 0
					
					if Offset == 0 then
						Offset = ButtonRef.current.AbsoluteSize.X
					end
					table.insert(Offsets, Offset)
				end
			end
		end
		local Current = p1.defaultUseProps.scrollingFrameRef.current
		local ButtonPadding = p1.defaultUseProps.buttonPadding
		
		if IsLeft == ConstantsModule.NAVIGATION_DIRECTION.IS_LEFT then
			local A = 0
			
			for _, Offset in Offsets do
				if not (A + Offset + ButtonPadding <= Current.CanvasPosition.X) then break end
				A = A + Offset + ButtonPadding
			end
			local C: number = A
			local D = 0
			
			for _, Offset in Offsets do
				if not (D + Offset + ButtonPadding <= Current.AbsoluteSize.X * 0.8) then break end
				D = D + Offset + ButtonPadding
				C = C - Offset - ButtonPadding
			end
			return (math.max(0, C))
		else
			local B = 0
			
			for _, Offset in Offsets do
				if not (B + Offset + ButtonPadding <= Current.CanvasPosition.X) then break end
				B = B + Offset + ButtonPadding
			end
			local E: number = B
			local F = 0
			
			for _, Offset in Offsets do
				if not (F + Offset + ButtonPadding <= Current.AbsoluteSize.X * 0.8) then break end
				F = F + Offset + ButtonPadding
				E = E + Offset + ButtonPadding
			end
			return E
		end
	end
	
	local function getGoal(p2)
		-- upvalues: OtterModule (upval), getScrollToLocation (copy), Config (upval)
		return OtterModule.spring(getScrollToLocation(p2), Config)
	end
	
	local function onPressHoldInputBegan(Input, IsLeft)
		-- upvalues: UseRefResult2 (copy), UseRefResult (copy), RunService (upval), ConstantsModule (upval), p1 (copy), disconnectHoldConn (copy), getNewCanvasPosition (copy)
		if Input.UserInputState ~= Enum.UserInputState.Begin then return end
		UseRefResult2.current = tick()
		disconnectHoldConn()
		UseRefResult.current = RunService.RenderStepped:Connect(function(DeltaTime)
			-- upvalues: UseRefResult2 (upval), ConstantsModule (upval), IsLeft (copy), p1 (upval), getNewCanvasPosition (upval)
			p1.defaultUseProps.updateCanvasPosition(getNewCanvasPosition((if IsLeft == ConstantsModule.NAVIGATION_DIRECTION.IS_LEFT then -1 else 1) * 500 * DeltaTime * (tick() - UseRefResult2.current) ^ 2))
		end)
	end
	
	local function onPressHoldInputEnded(Input, p2)
		-- upvalues: p1 (copy), UseRefResult2 (copy), UseRefResult1 (copy), setMotor (copy), getGoal (copy), OtterModule (upval), UseRefResult (copy), disconnectHoldConn (copy)
		if Input.UserInputState ~= Enum.UserInputState.End then return end
		local Current = p1.defaultUseProps.scrollingFrameRef.current
		
		if tick() - UseRefResult2.current <= 0.5 then
			if UseRefResult1.current then
				UseRefResult1.current:destroy()
			end
			setMotor(Current.CanvasPosition.X)
			
			if UseRefResult1.current then
				UseRefResult1.current:setGoal(getGoal(p2))
			end
		elseif UseRefResult1.current then
			UseRefResult1.current:setGoal(OtterModule.instant(Current.CanvasPosition.X))
		end
		disconnectHoldConn()
	end
	
	local function handleInputBegan(_, p2)
		-- upvalues: p1 (copy), onPressHoldInputBegan (copy)
		local OnPressHoldInputBegan: (any, any) -> () = p1.onPressHoldInputBegan or onPressHoldInputBegan
		
		if OnPressHoldInputBegan then
			OnPressHoldInputBegan(p2, p1.navDirection or "")
		end
	end
	
	local function handleInputEnded(_, p2)
		-- upvalues: p1 (copy), onPressHoldInputEnded (copy)
		local OnPressHoldInputEnded: (any, any) -> () = p1.onPressHoldInputEnded or onPressHoldInputEnded
		
		if OnPressHoldInputEnded then
			OnPressHoldInputEnded(p2, p1.navDirection or "")
		end
	end
	
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), setMotor (copy), UseRefResult (copy), UseRefResult1 (copy), disconnectHoldConn (copy)
		if p1.defaultUseProps then
			setMotor(0)
		end
		return function()
			-- upvalues: UseRefResult (upval), UseRefResult1 (upval), disconnectHoldConn (upval)
			disconnectHoldConn()
			if UseRefResult1.current then
				UseRefResult1.current:destroy()
				UseRefResult1.current = nil
			end
		end
	end, {})
	
	return {
		holdConnRef = UseRefResult,
		motorRef = UseRefResult1,
		timeOfInputBeganRef = UseRefResult2,
		handleInputBegan = handleInputBegan,
		handleInputEnded = handleInputEnded,
		disconnectHoldConn = disconnectHoldConn
	}
end