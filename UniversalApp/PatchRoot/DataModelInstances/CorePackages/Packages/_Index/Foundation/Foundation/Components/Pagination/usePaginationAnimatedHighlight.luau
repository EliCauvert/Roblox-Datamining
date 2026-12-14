local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local _ = require(Parent.Otter)
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local _ = require(Foundation.Enums.PaginationSize)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WrappersModule = require(Foundation.Utility.Wrappers)
local Connection = WrappersModule.Connection
local WrappersModuleInstance = WrappersModule.Instance
local Signal = WrappersModule.Signal
local _ = require(script.Parent.paginationSlotsUtils)

return function(Current, p1, p2, p3, p4)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseTokensModule (copy), ReactOtterModule (copy), ReactModule (copy), Signal (copy), WrappersModuleInstance (copy), Connection (copy)
	local Time100 = nil
	local Callback1 = nil
	local Callback2 = nil
	local Callback = nil
	local Callback3 = nil
	local UseRefResult = nil
	local UseRefResult1 = nil
	local UseRefResult2 = nil
	local UseRefResult3 = nil
	local UseRefResult4 = nil
	local resetTransitionState = nil
	local UseResult = nil
	local Callback4 = nil
	local UseResult2 = nil
	local CResult = ReactCompilerRuntimeModule.c(4)
	Time100 = UseTokensModule().Time.Time_100
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(0)
	Callback1 = UseAnimatedBindingResult2
	local UseAnimatedBindingResult1, UseAnimatedBindingResult2_1 = ReactOtterModule.useAnimatedBinding(0)
	Callback2 = UseAnimatedBindingResult2_1
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	Callback = UseBindingResult2
	local UseBindingResult1, UseBindingResult2_1 = ReactModule.useBinding(false)
	Callback3 = UseBindingResult2_1
	UseRefResult = ReactModule.useRef(Current)
	UseRefResult1 = ReactModule.useRef(false)
	UseRefResult2 = ReactModule.useRef(false)
	UseRefResult3 = ReactModule.useRef(nil)
	UseRefResult4 = ReactModule.useRef(nil)
	
	resetTransitionState = function(p5)
		-- upvalues: UseRefResult3 (ref), UseRefResult1 (ref), UseRefResult2 (ref)
		if UseRefResult3.current then
			task.cancel(UseRefResult3.current)
			UseRefResult3.current = nil
		end
		UseRefResult1.current = false
		
		if p5 then
			UseRefResult2.current = false
		end
	end
	
	UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult3 (ref), UseRefResult1 (ref), Time100 (ref), UseRefResult2 (ref), UseRefResult4 (ref)
		if UseRefResult3.current then
			task.cancel(UseRefResult3.current)
		end
		UseRefResult1.current = true
		UseRefResult3.current = task.delay(Time100, function()
			-- upvalues: UseRefResult3 (upval), UseRefResult1 (upval), UseRefResult2 (upval), UseRefResult4 (upval)
			UseRefResult3.current = nil
			UseRefResult1.current = false
			
			if UseRefResult2.current then
				UseRefResult2.current = false
				local CurrentFunction: () -> () = UseRefResult4.current
				
				if CurrentFunction then
					CurrentFunction()
				end
			end
		end)
	end, { Time100 })
	local UseResult1 = ReactModule.useCallback(function(p5, p6): boolean
		-- upvalues: p1 (copy), Callback3 (ref), UseRefResult1 (ref), UseRefResult2 (ref), Callback2 (ref), ReactOtterModule (upval), Callback1 (ref), UseResult (ref), Time100 (ref), Callback (ref)
		if not p5.current or not p1.current then
			Callback3(false)
			
			return false
		end
		local XDelta = p5.current.AbsolutePosition.X - p1.current.AbsolutePosition.X
		local X: number = p5.current.AbsoluteSize.X
		local Y: number = p5.current.AbsoluteSize.Y
		
		if X <= 0 or Y <= 0 then
			Callback3(false)
			
			return false
		end
		if p6 and UseRefResult1.current then
			UseRefResult2.current = true
			
			return false
		end
		if p6 then
			Callback2(ReactOtterModule.instant(X))
			Callback1(ReactOtterModule.instant(XDelta))
		else
			UseRefResult2.current = false
			UseResult()
			local config = {
				easingStyle = Enum.EasingStyle.Linear,
				duration = Time100
			}
			Callback1(ReactOtterModule.ease(XDelta, config))
			Callback2(ReactOtterModule.ease(X, config))
		end
		Callback(Y)
		Callback3(true)
		
		return true
	end, { Time100, p1, UseResult })
	Callback4 = UseResult1
	UseResult2 = ReactModule.useCallback(function()
		-- upvalues: Current (copy), p2 (copy), Callback4 (ref)
		if Current then
			local v1 = p2[Current]
			
			if v1 then
				Callback4(v1, true)
			end
		end
	end, { Current, p2, Callback4 })
	ReactModule.useLayoutEffect(function()
		-- upvalues: Current (copy), p2 (copy), UseRefResult (ref), resetTransitionState (ref), p1 (copy), Callback4 (ref), Callback3 (ref)
		if not Current then
			Callback3(false)
			UseRefResult.current = nil
			
			return
		end
		local v1 = p2[Current]
		local IsCurrentMatch = Current == UseRefResult.current
		
		if not IsCurrentMatch then
			resetTransitionState(true)
		end
		if v1 and v1.current and p1.current then
			Callback4(v1, IsCurrentMatch)
		else
			Callback3(false)
		end
		UseRefResult.current = Current
	end, {
		Current,
		p2,
		Callback4,
		p3,
		p4
	})
	ReactModule.useEffect(function()
		-- upvalues: Current (copy), p2 (copy), p1 (copy), Signal (upval), WrappersModuleInstance (upval), UseResult2 (ref), Connection (upval)
		if Current then
			local v1 = p2[Current]
			
			if v1 and v1.current and p1.current then
				local ConnectResult = Signal.Connect(WrappersModuleInstance.GetPropertyChangedSignal(v1.current, "AbsoluteSize"), UseResult2)
				local ConnectResult1 = Signal.Connect(WrappersModuleInstance.GetPropertyChangedSignal(v1.current, "AbsolutePosition"), UseResult2)
				local ConnectResult2 = Signal.Connect(WrappersModuleInstance.GetPropertyChangedSignal(p1.current, "AbsoluteSize"), UseResult2)
				local ConnectResult3 = Signal.Connect(WrappersModuleInstance.GetPropertyChangedSignal(p1.current, "AbsolutePosition"), UseResult2)
				
				return function()
					-- upvalues: Connection (upval), ConnectResult (copy), ConnectResult1 (copy), ConnectResult2 (copy), ConnectResult3 (copy)
					Connection.Disconnect(ConnectResult)
					Connection.Disconnect(ConnectResult1)
					Connection.Disconnect(ConnectResult2)
					Connection.Disconnect(ConnectResult3)
				end
			end
		end
		return function() end
	end, { Current, p2, UseResult2 })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult4 (ref), UseResult2 (ref)
		UseRefResult4.current = UseResult2
	end, { UseResult2 })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult3 (ref)
		return function()
			-- upvalues: UseRefResult3 (upval)
			if UseRefResult3.current then
				task.cancel(UseRefResult3.current)
				UseRefResult3.current = nil
			end
		end
	end, {})
	local CResultEntry = CResult[4]
	
	if CResult[1] ~= UseAnimatedBindingResult or CResult[2] ~= UseAnimatedBindingResult1 or CResult[3] ~= UseResult1 then
		CResultEntry = {
			activeItemHeight = UseBindingResult,
			highlightPosition = UseAnimatedBindingResult,
			highlightWidth = UseAnimatedBindingResult1,
			isVisible = UseBindingResult1,
			updateHighlight = Callback4
		}
		CResult[1] = UseAnimatedBindingResult
		CResult[2] = UseAnimatedBindingResult1
		CResult[3] = UseResult1
		CResult[4] = CResultEntry
	end
	return CResultEntry
end