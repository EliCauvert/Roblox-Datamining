local Parent = script:FindFirstAncestor("PageRuntime").Parent
local UseInputStoreModule = require(Parent.Adaptivity.View.React.useInputStore)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local ScrollToTopModule = require(script.Parent.scrollToTop)
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local _TweenInfo = TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

return {
	PullToRefresh = TypedReactModule.memo(function(p1)
		-- upvalues: UseInputStoreModule (copy), TypedReactModule (copy), SignalsReactModule (copy), TweenService (copy), _TweenInfo (copy), SignalsModule (copy), RunService (copy), UserInputService (copy), ScrollToTopModule (copy), FoundationModule (copy)
		local ScrollStore = p1.scrollStore
		local PullToRefresh = p1.pullToRefresh
		local Threshold = PullToRefresh.threshold
		local UseInputStoreModuleResult = UseInputStoreModule()
		local UseBindingResult, UseBindingResult2 = TypedReactModule.useBinding(0)
		local UseBindingResult1, UseBindingResult2_1 = TypedReactModule.useBinding(0)
		local UseBindingResult3, UseBindingResult2_2 = TypedReactModule.useBinding(0)
		local UseBindingResult4, UseBindingResult2_3 = TypedReactModule.useBinding(0)
		local UseSignalBindingResult = SignalsReactModule.useSignalBinding(PullToRefresh.getPhase)
		local UseSignalBindingResult1 = SignalsReactModule.useSignalBinding(PullToRefresh.getIsTouching)
		local UseRefResult = TypedReactModule.useRef(nil)
		local UseRefResult1 = TypedReactModule.useRef(nil)
		TypedReactModule.useEffect(function()
			-- upvalues: UseRefResult (copy), UseBindingResult2_1 (copy), UseRefResult1 (copy)
			local NumValue = Instance.new("NumberValue")
			UseRefResult.current = NumValue
			local ChangedConnection = NumValue.Changed:Connect(UseBindingResult2_1)
			
			return function()
				-- upvalues: ChangedConnection (copy), UseRefResult1 (upval), NumValue (copy), UseRefResult (upval)
				ChangedConnection:Disconnect()
				
				if UseRefResult1.current then
					UseRefResult1.current:Cancel()
				end
				NumValue:Destroy()
				UseRefResult.current = nil
			end
		end, { UseBindingResult2_1 })
		local UseResult = TypedReactModule.useCallback(function(Value, Value1, Callback)
			-- upvalues: UseRefResult (copy), UseRefResult1 (copy), TweenService (upval), _TweenInfo (upval)
			local Current = UseRefResult.current
			
			if Current == nil then return end
			if UseRefResult1.current then
				UseRefResult1.current:Cancel()
			end
			Current.Value = Value
			local Tween = TweenService:Create(Current, _TweenInfo, { Value = Value1 })
			UseRefResult1.current = Tween
			Tween.Completed:Connect(function(PlaybackState)
				-- upvalues: Callback (copy)
				if PlaybackState == Enum.PlaybackState.Completed and Callback then
					Callback()
				end
			end)
			Tween:Play()
		end, {})
		TypedReactModule.useEffect(function()
			-- upvalues: SignalsModule (upval), PullToRefresh (copy), UseBindingResult (copy), Threshold (copy), UseResult (copy), UseBindingResult2_1 (copy), UseBindingResult2_3 (copy), RunService (upval), UseBindingResult2_2 (copy)
			local RenderSteppedConnection = nil
			
			local function _()
				-- upvalues: RenderSteppedConnection (ref)
				if RenderSteppedConnection then
					RenderSteppedConnection:Disconnect()
					RenderSteppedConnection = nil
				end
			end
			
			local Effect = SignalsModule.createEffect(function(p2)
				-- upvalues: PullToRefresh (upval), RenderSteppedConnection (ref), UseBindingResult (upval), Threshold (upval), UseResult (upval), UseBindingResult2_1 (upval), UseBindingResult2_3 (upval), RunService (upval), UseBindingResult2_2 (upval)
				local Phase = PullToRefresh.getPhase(p2)
				
				if RenderSteppedConnection then
					RenderSteppedConnection:Disconnect()
					RenderSteppedConnection = nil
				end
				if Phase == "idle" then return end
				if Phase == "refreshing" then
					if -Threshold <= UseBindingResult:getValue() then
						UseResult(0, Threshold, nil)
					else
						UseBindingResult2_1(Threshold)
					end
				else
					UseBindingResult2_3(0)
					UseResult(Threshold, 0, function()
						-- upvalues: PullToRefresh (upval), UseBindingResult2_1 (upval)
						if PullToRefresh.getPhase(false) == "tweenBack" then
							PullToRefresh.tweenBackDone()
							UseBindingResult2_1(0)
							
							return
						end
					end)
				end
				local Total = 0
				RenderSteppedConnection = RunService.RenderStepped:Connect(function(DeltaTime: number)
					-- upvalues: Total (ref), Phase (copy), UseBindingResult2_2 (upval), UseBindingResult2_3 (upval)
					Total += DeltaTime
					
					if Phase == "refreshing" then
						UseBindingResult2_2(Total * 540)
						
						return
					else
						UseBindingResult2_3(Total)
					end
				end)
			end)
			
			return function()
				-- upvalues: Effect (copy), RenderSteppedConnection (ref)
				Effect()
				
				if RenderSteppedConnection then
					RenderSteppedConnection:Disconnect()
					RenderSteppedConnection = nil
				end
			end
		end, {
			PullToRefresh, Threshold, UseBindingResult, UseResult, UseBindingResult2_1,
			UseBindingResult2_3, UseBindingResult2_2
		})
		TypedReactModule.useEffect(function()
			-- upvalues: UserInputService (upval), ScrollStore (copy), ScrollToTopModule (upval), UseInputStoreModuleResult (copy)
			local StatusBarTappedConnection = UserInputService.StatusBarTapped:Connect(function()
				-- upvalues: ScrollStore (upval), ScrollToTopModule (upval), UseInputStoreModuleResult (upval)
				local ScrollingFrame = ScrollStore.getScrollingFrame(false)
				
				if ScrollingFrame then
					ScrollToTopModule(ScrollingFrame, UseInputStoreModuleResult)
				end
			end)
			
			return function()
				-- upvalues: StatusBarTappedConnection (copy)
				StatusBarTappedConnection:Disconnect()
			end
		end, { ScrollStore, UseInputStoreModuleResult })
		TypedReactModule.useEffect(function()
			-- upvalues: UserInputService (upval), PullToRefresh (copy)
			local InputBeganConnection = UserInputService.InputBegan:Connect(function(Input)
				-- upvalues: PullToRefresh (upval)
				if Input.UserInputType == Enum.UserInputType.Touch then
					PullToRefresh.touchBegan()
				end
			end)
			local InputEndedConnection = UserInputService.InputEnded:Connect(function(Input)
				-- upvalues: PullToRefresh (upval)
				if Input.UserInputType == Enum.UserInputType.Touch then
					PullToRefresh.touchEnded()
				end
			end)
			
			return function()
				-- upvalues: InputBeganConnection (copy), InputEndedConnection (copy)
				InputBeganConnection:Disconnect()
				InputEndedConnection:Disconnect()
			end
		end, { PullToRefresh })
		TypedReactModule.useEffect(function()
			-- upvalues: SignalsModule (upval), ScrollStore (copy), PullToRefresh (copy), UseBindingResult2 (copy)
			local Connection = nil
			
			local function _()
				-- upvalues: Connection (ref)
				if Connection then
					Connection:Disconnect()
					Connection = nil
				end
			end
			
			local Effect = SignalsModule.createEffect(function(p2)
				-- upvalues: ScrollStore (upval), Connection (ref), PullToRefresh (upval), UseBindingResult2 (upval)
				local ScrollingFrame = ScrollStore.getScrollingFrame(p2)
				
				if Connection then
					Connection:Disconnect()
					Connection = nil
				end
				if ScrollingFrame ~= nil then
					Connection = ScrollingFrame:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
						-- upvalues: ScrollingFrame (copy), PullToRefresh (upval), UseBindingResult2 (upval)
						local Y: number = ScrollingFrame.CanvasPosition.Y
						PullToRefresh.setPullOffset(Y)
						UseBindingResult2(if Y < 0 then Y else 0)
					end)
					
					return
				end
			end)
			
			return function()
				-- upvalues: Effect (copy), Connection (ref)
				Effect()
				
				if Connection then
					Connection:Disconnect()
					Connection = nil
				end
			end
		end, { ScrollStore, UseBindingResult2, PullToRefresh })
		
		return TypedReactModule.createElement(FoundationModule.View, {
			BackgroundTransparency = 1,
			ZIndex = 2,
			tag = "data-testid=PullToRefresh",
			Size = TypedReactModule.useMemo(function()
				-- upvalues: TypedReactModule (upval), UseBindingResult (copy), UseBindingResult1 (copy), UseSignalBindingResult (copy), UseSignalBindingResult1 (copy), Threshold (copy)
				return TypedReactModule.joinBindings({
					pullOffset = UseBindingResult,
					contentOffset = UseBindingResult1,
					phase = UseSignalBindingResult,
					isTouching = UseSignalBindingResult1
				}):map(function(p2): UDim2
					-- upvalues: Threshold (upval)
					return if p2.phase == "idle" then if p2.isTouching and p2.pullOffset < 0 then UDim2.new(1, 0, 0, (math.min(Threshold, (math.abs(p2.pullOffset))))) else UDim2.new(1, 0, 0, 0) elseif p2.phase == "refreshing" then UDim2.new(1, 0, 0, (math.max(p2.contentOffset, 0))) else UDim2.new(1, 0, 0, p2.contentOffset)
				end)
			end, {
				UseBindingResult,
				UseBindingResult1,
				UseSignalBindingResult,
				UseSignalBindingResult1,
				Threshold
			}),
			GroupTransparency = TypedReactModule.useMemo(function()
				-- upvalues: TypedReactModule (upval), UseBindingResult (copy), UseBindingResult1 (copy), UseBindingResult4 (copy), UseSignalBindingResult (copy), UseSignalBindingResult1 (copy), Threshold (copy)
				return TypedReactModule.joinBindings({
					pullOffset = UseBindingResult,
					contentOffset = UseBindingResult1,
					fadeTimer = UseBindingResult4,
					phase = UseSignalBindingResult,
					isTouching = UseSignalBindingResult1
				}):map(function(p2): number
					-- upvalues: Threshold (upval)
					return if p2.phase == "idle" then if p2.isTouching and p2.pullOffset < 0 then if p2.pullOffset <= -Threshold then 0 else 1 - math.abs(p2.pullOffset) * 0.04 else 1 elseif p2.phase == "refreshing" then if p2.contentOffset < Threshold then math.max(0, 1 - p2.contentOffset / Threshold) else 0 else math.min(1, p2.fadeTimer * 2)
				end)
			end, {
				UseBindingResult, UseBindingResult1, UseBindingResult4, UseSignalBindingResult,
				UseSignalBindingResult1, Threshold
			}),
			LayoutOrder = p1.layoutOrder
		}, {
			Spinner = TypedReactModule.createElement(FoundationModule.Icon, {
				name = FoundationModule.Enums.IconName.TwoArrowsSpinClockwise,
				Rotation = TypedReactModule.useMemo(function()
					-- upvalues: TypedReactModule (upval), UseBindingResult (copy), UseBindingResult3 (copy), UseSignalBindingResult (copy), Threshold (copy)
					return TypedReactModule.joinBindings({
						pullOffset = UseBindingResult,
						spinRotation = UseBindingResult3,
						phase = UseSignalBindingResult
					}):map(function(p2)
						-- upvalues: Threshold (upval)
						return if p2.phase == "idle" then if p2.pullOffset >= 0 or p2.pullOffset <= -Threshold then 0 else math.abs(p2.pullOffset) * 9.6 - 240 elseif p2.phase == "refreshing" then p2.spinRotation else 0
					end)
				end, {
					UseBindingResult,
					UseBindingResult3,
					UseSignalBindingResult,
					Threshold
				}),
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5)
			})
		})
	end)
}