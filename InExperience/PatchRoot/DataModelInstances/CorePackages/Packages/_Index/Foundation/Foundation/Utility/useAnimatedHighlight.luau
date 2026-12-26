-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local _ = require(Parent.Otter)
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local FlagsModule = require(Foundation.Utility.Flags)
local OrientationModule = require(Foundation.Enums.Orientation)
local _ = require(Foundation.Components.Types)
local UseAnimatedHighlightByOrientationModule = require(Foundation.Utility.useAnimatedHighlightByOrientation)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WrappersModule = require(Foundation.Utility.Wrappers)
local Connection = WrappersModule.Connection
local WrappersModuleInstance = WrappersModule.Instance
local Signal = WrappersModule.Signal

return function(Current, p1, p2, ...)
	-- upvalues: FlagsModule (copy), UseAnimatedHighlightByOrientationModule (copy), OrientationModule (copy), UseTokensModule (copy), ReactModule (copy), ReactOtterModule (copy), Signal (copy), WrappersModuleInstance (copy), Connection (copy)
	if FlagsModule.FoundationAnimatedHighlightByOrientation then
		local UseAnimatedHighlightByOrientationModuleResult = UseAnimatedHighlightByOrientationModule(OrientationModule.Horizontal, Current, p1, p2, { ... })
		
		return {
			activeItemHeight = UseAnimatedHighlightByOrientationModuleResult.crossSize,
			highlightPosition = UseAnimatedHighlightByOrientationModuleResult.position,
			highlightWidth = UseAnimatedHighlightByOrientationModuleResult.size
		}
	else
		local UseTokensModuleResult = UseTokensModule()
		local UseMemoResult = ReactModule.useMemo(function()
			-- upvalues: UseTokensModuleResult (copy)
			return {
				easingStyle = UseTokensModuleResult.Ease.StandardOut,
				duration = UseTokensModuleResult.Time.Time_200
			}
		end, { UseTokensModuleResult })
		local UseRefResult = ReactModule.useRef(Current)
		local UseRefResult1 = ReactModule.useRef(Current)
		local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(0, (ReactModule.useCallback(function()
			-- upvalues: UseRefResult1 (copy), UseRefResult (copy)
			UseRefResult1.current = UseRefResult.current
		end, {})))
		local UseAnimatedBindingResult1, UseAnimatedBindingResult2_1 = ReactOtterModule.useAnimatedBinding(0)
		local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
		local UseResult = ReactModule.useCallback(function(p3)
			-- upvalues: p1 (copy), Current (copy), UseRefResult1 (copy), UseAnimatedBindingResult2_1 (copy), ReactOtterModule (upval), UseAnimatedBindingResult2 (copy), UseMemoResult (copy), UseBindingResult2 (copy)
			if p3.current and p1.current then
				local XDelta = p3.current.AbsolutePosition.X - p1.current.AbsolutePosition.X
				local X = p3.current.AbsoluteSize.X
				
				if Current == UseRefResult1.current then
					UseAnimatedBindingResult2_1((ReactOtterModule.instant(X)))
					UseAnimatedBindingResult2((ReactOtterModule.instant(XDelta)))
				else
					UseAnimatedBindingResult2(ReactOtterModule.ease(XDelta, UseMemoResult))
					UseAnimatedBindingResult2_1(ReactOtterModule.ease(X, UseMemoResult))
				end
				UseBindingResult2(p3.current.AbsoluteSize.Y)
			end
		end, { UseMemoResult, Current })
		ReactModule.useEffect(function()
			-- upvalues: Current (copy), p2 (copy), UseResult (copy), p1 (copy), Signal (upval), WrappersModuleInstance (upval), Connection (upval)
			if Current then
				local v1 = p2[Current]
				
				local function animateHighlight()
					-- upvalues: v1 (copy), UseResult (upval)
					if v1 then
						UseResult(v1)
					end
				end
				
				if v1 and v1.current and p1.current then
					local ConnectResult = Signal.Connect(WrappersModuleInstance.GetPropertyChangedSignal(v1.current, "AbsoluteSize"), animateHighlight)
					local ConnectResult1 = Signal.Connect(WrappersModuleInstance.GetPropertyChangedSignal(v1.current, "AbsolutePosition"), animateHighlight)
					local ConnectResult2 = Signal.Connect(WrappersModuleInstance.GetPropertyChangedSignal(p1.current, "AbsoluteSize"), animateHighlight)
					
					return function()
						-- upvalues: Connection (upval), ConnectResult (copy), ConnectResult1 (copy), ConnectResult2 (copy)
						Connection.Disconnect(ConnectResult)
						Connection.Disconnect(ConnectResult1)
						Connection.Disconnect(ConnectResult2)
					end
				end
			end
			return function() end
		end, { Current })
		ReactModule.useEffect(function()
			-- upvalues: Current (copy), p2 (copy), p1 (copy), UseResult (copy), UseRefResult (copy)
			if Current then
				local v1 = p2[Current]
				
				if v1 and v1.current and p1.current then
					UseResult(v1)
				end
				UseRefResult.current = Current
			end
		end, { Current, ... })
		
		return {
			activeItemHeight = UseBindingResult,
			highlightPosition = UseAnimatedBindingResult,
			highlightWidth = UseAnimatedBindingResult1
		}
	end
end