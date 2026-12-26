-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 9.1ms ]]

local TiltLoadingScreen = script:FindFirstAncestor("TiltLoadingScreen")
local Parent = TiltLoadingScreen.Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local MotionModule = require(Parent1.Motion)
local _ = require(Parent.LoadingScreenMilestones.Types)
local ContentId = require(Parent.LoadingScreenMilestones.Constants).ContentId
local RunService = game:GetService("RunService")
local FFlagLoadingScreenMilestones = require(Parent1.SharedFlags).FFlagLoadingScreenMilestones
local FFlagTiltLoadingScreenEnterExitHold = require(Parent1.SharedFlags).FFlagTiltLoadingScreenEnterExitHold
local ConstantsModule = require(TiltLoadingScreen.Constants)
local Animation = ConstantsModule.ANIMATION
local Lockup = ConstantsModule.LOCKUP
local TiltDegrees = ConstantsModule.KEYART.TILT_DEGREES
local State = MotionModule.createState({
	keyart = 0,
	frame = 0,
	title = 0,
	creator = 0,
	verified = 0
})

local function revealed(p1, ArtDur)
	-- upvalues: MotionModule (copy)
	return MotionModule.createState(p1, { default = MotionModule.transition({ duration = ArtDur }) })
end

local RevealedResult = revealed({ keyart = 1 }, Animation.artDur)
local RevealedResult1 = revealed({ frame = 1 }, Animation.artDur)
local RevealedResult2 = revealed({ title = 1 }, Animation.textDur)
local RevealedResult3 = revealed({ creator = 1, verified = 1 }, Animation.textDur)
local State1 = MotionModule.createState({
	keyart = 0,
	frame = 0,
	title = 0,
	creator = 0,
	verified = 0
}, {
	default = MotionModule.transition({ duration = Animation.closeDur })
})
local State2 = MotionModule.createState({
	keyart = 1,
	frame = 1,
	title = 1,
	creator = 1,
	verified = 1
}, { default = MotionModule.transition({ duration = 0 }) })

local function clamp01(Value: number): number --[[ Line: 57 | Recovered 5 calls inlined by the compiler ]]
	return (math.clamp(Value, 0, 1))
end

local function scaleFromReveal(A: number): number
	-- upvalues: clamp01 (copy)
	return (math.min(1, clamp01(A) * 0.5 + 0.5))
end

local function slideFromReveal(p1: number, SubSlide): UDim
	-- upvalues: clamp01 (copy)
	return UDim.new(0, (1 - clamp01(p1)) * SubSlide)
end

local _ = require(TiltLoadingScreen.Types)

return function(Current)
	-- upvalues: MotionModule (copy), State (copy), ReactModule (copy), FFlagLoadingScreenMilestones (copy), RevealedResult3 (copy), ContentId (copy), FFlagTiltLoadingScreenEnterExitHold (copy), Animation (copy), RevealedResult2 (copy), RevealedResult (copy), RevealedResult1 (copy), State1 (copy), State2 (copy), RunService (copy), TiltDegrees (copy), scaleFromReveal (copy), clamp01 (copy), slideFromReveal (copy), Lockup (copy)
	local UseMotionResult, UseMotionResult2 = MotionModule.useMotion(State)
	local UseRefResult = ReactModule.useRef(UseMotionResult2)
	UseRefResult.current = UseMotionResult2
	local UseRefResult1 = if FFlagLoadingScreenMilestones then ReactModule.useRef({}) else nil
	local UseRefResult2 = if FFlagLoadingScreenMilestones then ReactModule.useRef(Current.onContentRevealComplete) else nil
	
	if FFlagLoadingScreenMilestones then
		ReactModule.useLayoutEffect(function()
			-- upvalues: UseRefResult2 (copy), Current (copy)
			if UseRefResult2 then
				UseRefResult2.current = Current.onContentRevealComplete
			end
			return function()
				-- upvalues: UseRefResult2 (upval)
				if UseRefResult2 then
					UseRefResult2.current = nil
				end
			end
		end, { Current.onContentRevealComplete })
	end
	local UseRefResult3 = ReactModule.useRef(Current)
	UseRefResult3.current = Current
	local UseRefResult4 = ReactModule.useRef(Current.onEnterComplete)
	UseRefResult4.current = Current.onEnterComplete
	local UseRefResult5 = ReactModule.useRef({})
	local UseRefResult6 = ReactModule.useRef({
		timeline = false,
		cascade = false,
		title = false,
		creator = false,
		enterComplete = false
	})
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	local UseBindingResult1, UseBindingResult2_1 = ReactModule.useBinding(Current.reducedMotion)
	ReactModule.useEffect(function()
		-- upvalues: UseBindingResult2_1 (copy), Current (copy)
		UseBindingResult2_1(Current.reducedMotion)
	end, { Current.reducedMotion })
	
	local function cancelScheduled()
		-- upvalues: UseRefResult5 (copy)
		for _, Value in UseRefResult5.current do
			pcall(task.cancel, Value)
		end
		UseRefResult5.current = {}
	end
	
	local function schedule(Delay, FireEnterComplete) --[[ Line: 124 | Recovered 5 calls inlined by the compiler ]]
		-- upvalues: UseRefResult5 (copy)
		table.insert(UseRefResult5.current, (task.delay(Delay, FireEnterComplete)))
	end
	
	local function canAnimate(): boolean --[[ Line: 129 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: UseRefResult3 (copy)
		local Current = UseRefResult3.current
		
		return not Current.reducedMotion and not Current.isDismissing
	end
	
	local function fireEnterComplete()
		-- upvalues: UseRefResult6 (copy), UseRefResult4 (copy)
		if UseRefResult6.current.enterComplete then return end
		UseRefResult6.current.enterComplete = true
		
		if UseRefResult4.current then
			UseRefResult4.current()
		end
	end
	
	local function animateContentReveal(State, List)
		-- upvalues: UseRefResult1 (copy), UseRefResult (copy), UseRefResult3 (copy), UseRefResult2 (copy)
		local CurrentEntry = {}
		
		for _, Value in List do
			UseRefResult1.current[Value] = CurrentEntry
		end
		UseRefResult.current(State, {
			onAnimationComplete = function(Enabled)
				-- upvalues: UseRefResult3 (upval), UseRefResult2 (upval), List (copy), UseRefResult1 (copy), CurrentEntry (copy)
				if Enabled ~= true or UseRefResult3.current.isDismissing then return end
				local Current: (any) -> () = if UseRefResult2 then UseRefResult2.current else nil
				
				if Current then
					for _, Value in List do
						if UseRefResult1.current[Value] == CurrentEntry then
							Current(Value)
						end
					end
				end
			end
		})
	end
	
	local function startCreator()
		-- upvalues: UseRefResult6 (copy), UseRefResult3 (copy), FFlagLoadingScreenMilestones (upval), animateContentReveal (copy), RevealedResult3 (upval), ContentId (upval), UseRefResult (copy), FFlagTiltLoadingScreenEnterExitHold (upval), Animation (upval), fireEnterComplete (copy), UseRefResult5 (copy), canAnimate (copy), schedule (copy)
		if not UseRefResult6.current.creator then
			if canAnimate() then
				UseRefResult6.current.creator = true
				
				if FFlagLoadingScreenMilestones then
					animateContentReveal(RevealedResult3, { ContentId.Creator })
				else
					UseRefResult.current(RevealedResult3)
				end
				if FFlagTiltLoadingScreenEnterExitHold then
					schedule(Animation.textDur, fireEnterComplete)
				end
			end
		end
	end
	
	local function startTitle()
		-- upvalues: UseRefResult6 (copy), UseRefResult3 (copy), FFlagLoadingScreenMilestones (upval), animateContentReveal (copy), RevealedResult2 (upval), ContentId (upval), UseRefResult (copy), Animation (upval), startCreator (copy), UseRefResult5 (copy), canAnimate (copy), schedule (copy)
		if not UseRefResult6.current.title and UseRefResult3.current.contentReady then
			if canAnimate() then
				UseRefResult6.current.title = true
				
				if FFlagLoadingScreenMilestones then
					animateContentReveal(RevealedResult2, { ContentId.Title })
				else
					UseRefResult.current(RevealedResult2)
				end
				schedule(Animation.titleDelay, startCreator)
			end
		end
	end
	
	local function startTimeline()
		-- upvalues: UseRefResult6 (copy), UseRefResult3 (copy), FFlagLoadingScreenMilestones (upval), animateContentReveal (copy), RevealedResult (upval), ContentId (upval), UseRefResult (copy), Animation (upval), RevealedResult1 (upval), UseRefResult5 (copy), startTitle (copy), FFlagTiltLoadingScreenEnterExitHold (upval), UseRefResult4 (copy), canAnimate (copy), schedule (copy)
		if not UseRefResult6.current.timeline then
			if canAnimate() then
				UseRefResult6.current.timeline = true
				
				if FFlagLoadingScreenMilestones then
					animateContentReveal(RevealedResult, { ContentId.Thumbnail })
				else
					UseRefResult.current(RevealedResult)
				end
				schedule(Animation.artDelay, function()
					-- upvalues: UseRefResult3 (upval), UseRefResult (upval), RevealedResult1 (upval), canAnimate (upval)
					if canAnimate() then
						UseRefResult.current(RevealedResult1)
					end
				end)
				schedule(Animation.cascade, function()
					-- upvalues: UseRefResult6 (upval), startTitle (upval)
					UseRefResult6.current.cascade = true
					startTitle()
				end)
				
				if FFlagTiltLoadingScreenEnterExitHold then
					schedule(Animation.artDur, function()
						-- upvalues: UseRefResult6 (upval), UseRefResult4 (upval)
						if not UseRefResult6.current.title then
							if UseRefResult6.current.enterComplete then return end
							UseRefResult6.current.enterComplete = true
							
							if UseRefResult4.current then
								UseRefResult4.current()
							end
						end
					end)
				end
			end
		end
	end
	
	local function startExitTimeline() --[[ Line: 223 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: UseRefResult (copy), State1 (upval)
		UseRefResult.current(State1)
	end
	
	local function freeze()
		-- upvalues: UseRefResult (copy), MotionModule (upval), UseMotionResult (copy)
		UseRefResult.current(MotionModule.createState({
			keyart = UseMotionResult.keyart:getValue(),
			frame = UseMotionResult.frame:getValue(),
			title = UseMotionResult.title:getValue(),
			creator = UseMotionResult.creator:getValue(),
			verified = UseMotionResult.verified:getValue()
		}, { default = MotionModule.transition({ duration = 0 }) }))
	end
	
	ReactModule.useEffect(function()
		-- upvalues: FFlagLoadingScreenMilestones (upval), UseRefResult1 (copy), Current (copy), cancelScheduled (copy), UseRefResult (copy), State (upval), State1 (upval), UseRefResult6 (copy), animateContentReveal (copy), State2 (upval), ContentId (upval), FFlagTiltLoadingScreenEnterExitHold (upval), UseRefResult4 (copy), startTimeline (copy), startTitle (copy), startExitTimeline (copy)
		if FFlagLoadingScreenMilestones and UseRefResult1 and (Current.isDismissing or Current.reducedMotion) then
			UseRefResult1.current = {}
		end
		if Current.isDismissing then
			cancelScheduled()
			
			if Current.reducedMotion then
				UseRefResult.current(State)
			else
				startExitTimeline()
			end
		else
			if Current.reducedMotion then
				cancelScheduled()
				UseRefResult6.current = {
					timeline = true,
					cascade = true,
					title = true,
					creator = true,
					enterComplete = false
				}
				
				if FFlagLoadingScreenMilestones then
					animateContentReveal(State2, { ContentId.Title, ContentId.Creator, ContentId.Thumbnail })
				else
					UseRefResult.current(State2)
				end
				if FFlagTiltLoadingScreenEnterExitHold then
					if UseRefResult6.current.enterComplete then return end
					UseRefResult6.current.enterComplete = true
					
					if UseRefResult4.current then
						UseRefResult4.current()
					end
				end
			else
				startTimeline()
				
				if Current.contentReady and UseRefResult6.current.cascade then
					startTitle()
				end
			end
		end
	end, {
		Current.contentReady,
		Current.isDismissing,
		Current.reducedMotion
	})
	ReactModule.useEffect(function()
		-- upvalues: Current (copy), RunService (upval), UseBindingResult2 (copy)
		if Current.reducedMotion or Current.isDismissing then return end
		local ClockTime = os.clock()
		local HeartbeatConnection = RunService.Heartbeat:Connect(function()
			-- upvalues: UseBindingResult2 (upval), ClockTime (copy)
			UseBindingResult2(os.clock() - ClockTime)
		end)
		
		return function()
			-- upvalues: HeartbeatConnection (copy)
			HeartbeatConnection:Disconnect()
		end
	end, { Current.isDismissing, Current.reducedMotion })
	ReactModule.useEffect(function()
		-- upvalues: FFlagLoadingScreenMilestones (upval), UseRefResult1 (copy), cancelScheduled (copy), freeze (copy)
		return function()
			-- upvalues: FFlagLoadingScreenMilestones (upval), UseRefResult1 (upval), cancelScheduled (upval), freeze (upval)
			if FFlagLoadingScreenMilestones and UseRefResult1 then
				UseRefResult1.current = {}
			end
			cancelScheduled()
			freeze()
		end
	end, {})
	local UseRefResult7 = ReactModule.useRef(nil)
	
	if UseRefResult7.current == nil then
		UseRefResult7.current = {
			keyart = {
				rotation = UseMotionResult.keyart:map(function(A: number)
					-- upvalues: TiltDegrees (upval), clamp01 (upval)
					return TiltDegrees * clamp01(A)
				end),
				sizeScale = UseMotionResult.keyart:map(scaleFromReveal),
				coverTransparency = UseMotionResult.keyart:map(clamp01)
			},
			frame = {
				rotation = ReactModule.joinBindings({
					reveal = UseMotionResult.frame,
					elapsed = UseBindingResult,
					shouldReduceMotion = UseBindingResult1
				}):map(function(p1)
					-- upvalues: Animation (upval), TiltDegrees (upval), clamp01 (upval)
					local Reveal: number = p1.reveal
					local Elapsed = p1.elapsed
					
					return -TiltDegrees * Reveal + (if p1.shouldReduceMotion then 0 else math.sin(Elapsed * Animation.wobbleSpeed * 2 * math.pi * 0.28 + 0.9) * Animation.wobbleAngle * 1.4 * clamp01(Reveal))
				end),
				sizeScale = UseMotionResult.frame:map(scaleFromReveal),
				groupTransparency = UseMotionResult.frame:map(function(A: number): number
					-- upvalues: clamp01 (upval)
					return (math.min(1, (1 - clamp01(A)) * 2))
				end)
			},
			title = {
				reveal = UseMotionResult.title,
				slide = UseMotionResult.title:map(function(p1)
					-- upvalues: slideFromReveal (upval), Lockup (upval)
					return slideFromReveal(p1, Lockup.TITLE_SLIDE)
				end)
			},
			creator = {
				reveal = UseMotionResult.creator,
				slide = UseMotionResult.creator:map(function(p1)
					-- upvalues: slideFromReveal (upval), Lockup (upval)
					return slideFromReveal(p1, Lockup.SUB_SLIDE)
				end)
			},
			verified = { reveal = UseMotionResult.verified }
		}
	end
	return UseRefResult7.current
end