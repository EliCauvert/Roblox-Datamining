-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 9.3ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local ReactModule = require(Parent.React)
local GetInspectAvatarHeroStoreModule = require(ProfilePlatform.Stores.GetInspectAvatarHeroStore)
local _ = require(Parent.EditProfileBackground)
local _ = require(script.Parent.Types)
local Data = {
	rootHeight = 0,
	progress = 0,
	heroPosition = Vector2.zero,
	heroSize = Vector2.zero
}

local function ease(Alpha)
	-- upvalues: TweenService (copy)
	return TweenService:GetValue(Alpha, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
end

local function panelTop(p1) --[[ Line: 83 | Recovered 2 calls inlined by the compiler ]]
	return p1.heroPosition.Y + p1.heroSize.Y
end

return function(p1)
	-- upvalues: RunService (copy), UserInputService (copy), ReactModule (copy), Data (copy), HttpService (copy), TweenService (copy), GetInspectAvatarHeroStoreModule (copy), panelTop (copy)
	local ServiceOverrides = p1.serviceOverrides
	local RunService1 = if ServiceOverrides and ServiceOverrides.runService then ServiceOverrides.runService else RunService
	local UserInputService1 = if ServiceOverrides and ServiceOverrides.userInputService then ServiceOverrides.userInputService else UserInputService
	local Clock = if ServiceOverrides and ServiceOverrides.clock then ServiceOverrides.clock else os.clock
	local Scene = p1.scene
	local UseStateResult = ReactModule.useState(function()
		-- upvalues: p1 (copy)
		return {
			isInstant = p1.reducedMotion == true,
			keepScroll = p1.keepScroll == true
		}
	end)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(0)
	local UseRefResult2 = ReactModule.useRef(nil)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(Data)
	local UseStateResult1, UseStateResult2 = ReactModule.useState(false)
	local UseRefResult3 = ReactModule.useRef(false)
	local UseRefResult4 = ReactModule.useRef(false)
	local UseRefResult5 = ReactModule.useRef(p1.onClosed)
	UseRefResult5.current = p1.onClosed
	local UseRefResult6 = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: Scene (copy), UseRefResult3 (copy), UseRefResult4 (copy), UseRefResult5 (copy), UseStateResult (copy), UseRefResult6 (copy), Data (upval), HttpService (upval), RunService1 (copy), UseRefResult (copy), UseRefResult2 (copy), UseRefResult1 (copy), TweenService (upval), UseBindingResult2 (copy)
		if Scene then
			local ViewportFrame = Scene.viewportFrame
			local ScrollingFrame = if UseStateResult.keepScroll then nil else ViewportFrame:FindFirstAncestorWhichIsA("ScrollingFrame")
			local Current = UseRefResult6.current
			local Current1 = if Current and Current.scene == Scene then Current else {
				progress = 0,
				scene = Scene,
				startCanvas = if ScrollingFrame and ScrollingFrame.CanvasPosition.Y > 0 then ScrollingFrame.CanvasPosition else nil
			}
			UseRefResult6.current = Current1
			local Data1 = Data
			local Text = "InspectAvatarSlideIn_" .. HttpService:GenerateGUID(false)
			local A: number = if UseStateResult.isInstant then 0.001 else 0.32
			local B: number = if UseStateResult.isInstant then 0.001 else 0.26
			RunService1:BindToRenderStep(Text, Enum.RenderPriority.Last.Value, function(DeltaTime)
				-- upvalues: UseRefResult3 (upval), UseRefResult (upval), UseRefResult2 (upval), UseRefResult1 (upval), Current1 (copy), B (copy), A (copy), TweenService (upval), ScrollingFrame (copy), ViewportFrame (copy), Data1 (ref), UseBindingResult2 (upval), UseRefResult4 (upval), UseRefResult5 (upval)
				local Current = UseRefResult3.current
				local Current2 = UseRefResult.current
				local Current3 = UseRefResult2.current
				
				if Current2 and Current3 and not Current then
					Current1.progress = 1 - (1 - (1 - math.clamp(Current2.offset / math.max(1, UseRefResult1.current), 0, 1))) ^ 1 / 3
				elseif Current then
					Current1.progress = math.max(0, Current1.progress - DeltaTime / B)
				else
					Current1.progress = math.min(1, Current1.progress + DeltaTime / A)
				end
				local Progress: number = Current1.progress
				local Value: number = TweenService:GetValue(Progress, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
				local StartCanvas = Current1.startCanvas
				
				if ScrollingFrame and StartCanvas and not Current then
					ScrollingFrame.CanvasPosition = Vector2.new(StartCanvas.X, StartCanvas.Y * (1 - Value))
					
					if Value >= 1 then
						Current1.startCanvas = nil
					end
				end
				if Current3 then
					local AbsolutePositionDelta = ViewportFrame.AbsolutePosition - Current3.AbsolutePosition
					local AbsoluteSize = ViewportFrame.AbsoluteSize
					local Y = Current3.AbsoluteSize.Y
					UseRefResult1.current = math.max(0, Y - (AbsolutePositionDelta.Y + AbsoluteSize.Y))
					
					if AbsolutePositionDelta ~= Data1.heroPosition or AbsoluteSize ~= Data1.heroSize or Y ~= Data1.rootHeight or Value ~= Data1.progress then
						Data1 = {
							heroPosition = AbsolutePositionDelta,
							heroSize = AbsoluteSize,
							rootHeight = Y,
							progress = Value
						}
						UseBindingResult2(Data1)
					end
				end
				if Current and Progress <= 0 and not UseRefResult4.current then
					UseRefResult4.current = true
					UseRefResult5.current()
				end
			end)
			
			return function()
				-- upvalues: RunService1 (upval), Text (copy)
				RunService1:UnbindFromRenderStep(Text)
			end
		else
			if UseRefResult3.current and not UseRefResult4.current then
				UseRefResult4.current = true
				UseRefResult5.current()
			end
			return nil
		end
	end, { Scene, RunService1, UseBindingResult2, UseStateResult })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult3 (copy), UseStateResult2 (copy), Scene (copy), UseRefResult4 (copy), UseRefResult5 (copy)
		if UseRefResult3.current then return end
		UseRefResult3.current = true
		UseStateResult2(true)
		
		if not Scene then
			UseRefResult4.current = true
			UseRefResult5.current()
		end
	end, { Scene })
	local UseRefResult7 = ReactModule.useRef(UseResult)
	UseRefResult7.current = UseResult
	local UseResult1 = ReactModule.useCallback(function(_, Input)
		-- upvalues: Scene (copy), UseRefResult3 (copy), UseRefResult (copy), UseRefResult6 (copy), TweenService (upval), UseRefResult1 (copy), Clock (copy)
		if not Scene or UseRefResult3.current or UseRefResult.current then return end
		local IsUserInputTypeMatch = Input.UserInputType == Enum.UserInputType.Touch
		
		if IsUserInputTypeMatch or Input.UserInputType == Enum.UserInputType.MouseButton1 then
			local Current = UseRefResult6.current
			local ScaledValue = if Current then (1 - TweenService:GetValue(Current.progress, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)) * UseRefResult1.current else 0
			UseRefResult.current = {
				velocity = 0,
				input = Input,
				isTouch = IsUserInputTypeMatch,
				startY = Input.Position.Y,
				startOffset = ScaledValue,
				offset = ScaledValue,
				lastY = Input.Position.Y,
				lastTime = Clock()
			}
		end
	end, { Scene, Clock })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), Clock (copy), UseRefResult1 (copy), UseRefResult7 (copy), UserInputService1 (copy)
		local function isHandleInput(Current, Input, MouseButton): boolean --[[ Line: 239 | Recovered 2 calls inlined by the compiler ]]
			return if Current.isTouch then Input == Current.input else Input.UserInputType == MouseButton
		end
		
		local function letGo(Current) --[[ Line: 245 | Recovered 3 calls inlined by the compiler ]]
			-- upvalues: UseRefResult (upval), Clock (upval), UseRefResult1 (upval), UseRefResult7 (upval)
			UseRefResult.current = nil
			local Velocity = if Clock() - Current.lastTime > 0.1 then 0 else Current.velocity
			local Largest = math.max(80, UseRefResult1.current * 0.25)
			
			if Current.offset > Current.startOffset and Largest <= Current.offset or Velocity >= 800 then
				UseRefResult7.current()
			end
		end
		
		local InputChangedConnection = UserInputService1.InputChanged:Connect(function(Input)
			-- upvalues: UseRefResult (upval), UserInputService1 (upval), Clock (upval), UseRefResult1 (upval), UseRefResult7 (upval), letGo (copy), isHandleInput (copy)
			local Current = UseRefResult.current
			
			if Current then
				local MouseMovement = Enum.UserInputType.MouseMovement
				
				if isHandleInput(Current, Input, MouseMovement) then
					if Current.isTouch or UserInputService1:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
						local ClockResult = Clock()
						local Y = Input.Position.Y
						local ClockResultDelta = ClockResult - Current.lastTime
						
						if ClockResultDelta > 0 then
							Current.velocity = (Y - Current.lastY) / ClockResultDelta
						end
						Current.lastY = Y
						Current.lastTime = ClockResult
						Current.offset = math.max(0, Current.startOffset + Y - Current.startY)
					else
						letGo(Current)
					end
				end
			end
		end)
		local InputEndedConnection = UserInputService1.InputEnded:Connect(function(Input)
			-- upvalues: UseRefResult (upval), Clock (upval), UseRefResult1 (upval), UseRefResult7 (upval), letGo (copy), isHandleInput (copy)
			local Current = UseRefResult.current
			
			if Current then
				local MouseButton1 = Enum.UserInputType.MouseButton1
				
				if isHandleInput(Current, Input, MouseButton1) then
					letGo(Current)
				end
			end
		end)
		local WindowFocusReleasedConnection = UserInputService1.WindowFocusReleased:Connect(function()
			-- upvalues: UseRefResult (upval), Clock (upval), UseRefResult1 (upval), UseRefResult7 (upval), letGo (copy)
			local Current = UseRefResult.current
			
			if Current then
				letGo(Current)
			end
		end)
		
		return function()
			-- upvalues: InputChangedConnection (copy), InputEndedConnection (copy), WindowFocusReleasedConnection (copy), UseRefResult (upval)
			InputChangedConnection:Disconnect()
			InputEndedConnection:Disconnect()
			WindowFocusReleasedConnection:Disconnect()
			UseRefResult.current = nil
		end
	end, { UserInputService1, Clock })
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseBindingResult (copy), panelTop (upval)
		return {
			heroPosition = UseBindingResult:map(function(p2): UDim2
				return UDim2.fromOffset(p2.heroPosition.X, p2.heroPosition.Y)
			end),
			heroSize = UseBindingResult:map(function(p2): UDim2
				return UDim2.fromOffset(p2.heroSize.X, p2.heroSize.Y)
			end),
			panelPosition = UseBindingResult:map(function(p2): UDim2
				-- upvalues: panelTop (upval)
				local PanelTopResult = panelTop(p2)
				
				return UDim2.fromOffset(p2.heroPosition.X, PanelTopResult + (1 - p2.progress) * math.max(0, p2.rootHeight - PanelTopResult))
			end),
			panelSize = UseBindingResult:map(function(p2): UDim2
				-- upvalues: panelTop (upval)
				return UDim2.fromOffset(p2.heroSize.X, (math.max(0, p2.rootHeight - panelTop(p2))))
			end),
			chromeFade = UseBindingResult:map(function(p2)
				return p2.progress
			end)
		}
	end, { UseBindingResult })
	local UserId = p1.userId
	ReactModule.useEffect(function()
		-- upvalues: Scene (copy), GetInspectAvatarHeroStoreModule (upval), UseMemoResult (copy), UserId (copy)
		if Scene then
			local InspectAvatarHeroStoreModule = GetInspectAvatarHeroStoreModule(false)
			local ChromeFade = UseMemoResult.chromeFade
			InspectAvatarHeroStoreModule.setChromeFade(UserId, ChromeFade)
			
			return function()
				-- upvalues: InspectAvatarHeroStoreModule (copy), UserId (upval), ChromeFade (copy)
				if InspectAvatarHeroStoreModule.getChromeFades(false)[UserId] == ChromeFade then
					InspectAvatarHeroStoreModule.setChromeFade(UserId, nil)
				end
			end
		else
			return nil
		end
	end, { Scene, UserId, UseMemoResult })
	
	return {
		scene = Scene,
		rootRef = UseRefResult2,
		heroPosition = UseMemoResult.heroPosition,
		heroSize = UseMemoResult.heroSize,
		panelPosition = UseMemoResult.panelPosition,
		panelSize = UseMemoResult.panelSize,
		isClosing = UseStateResult1,
		requestClose = UseResult,
		onHandleInputBegan = UseResult1
	}
end