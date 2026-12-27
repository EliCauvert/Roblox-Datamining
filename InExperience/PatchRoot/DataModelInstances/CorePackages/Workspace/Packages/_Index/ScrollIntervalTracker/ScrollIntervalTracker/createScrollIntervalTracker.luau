local ScrollIntervalTracker = script:FindFirstAncestor("ScrollIntervalTracker")
local Parent = ScrollIntervalTracker.Parent
local LoggerModule = require(ScrollIntervalTracker.Logger)
local CryoModule = require(Parent.Cryo)
local FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels = require(Parent.SharedFlags).FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels
local RunService = game:GetService("RunService")
local config = { minDistancePx = 50, stableFramesRequired = 5 }

return function(Callback1, Callback, ScrollFrame, p1, p2)
	-- upvalues: CryoModule (copy), config (copy), LoggerModule (copy), FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels (copy), RunService (copy)
	local JoinResult = CryoModule.Dictionary.join(config, p2 or {})
	local Flag = false
	local v1 = nil
	local NewMagnitude = 0
	local Count = 0
	local v2 = nil
	local Config = nil
	
	local function _(PreviousPositionY)
		-- upvalues: Config (ref)
		local CurrentTime = tick()
		Config = {
			distanceScreens = 0,
			startTime = CurrentTime,
			previousTime = CurrentTime,
			previousPositionY = PreviousPositionY,
			lastMovingTime = CurrentTime
		}
	end
	
	local function recordMotion(p3, PreviousPositionY)
		-- upvalues: ScrollFrame (copy)
		local CurrentTime = tick()
		local Magnitude = math.abs(PreviousPositionY - p3.previousPositionY)
		local CurrentTimeDelta = CurrentTime - p3.previousTime
		local LastFrameTime: number = p3.lastFrameTime
		
		if LastFrameTime then
			CurrentTimeDelta = math.min(CurrentTimeDelta, (math.max(CurrentTime - LastFrameTime, p3.lastFrameGapSeconds or 0)))
		end
		p3.previousPositionY = PreviousPositionY
		p3.previousTime = CurrentTime
		
		if Magnitude == 0 then return end
		local Y: number = ScrollFrame.AbsoluteWindowSize.Y
		
		if Y <= 0 then
			p3.lastMovingTime = CurrentTime
			p3.distanceScreens = nil
			
			return
		end
		local MagnitudeRatio = Magnitude / Y
		
		if MagnitudeRatio > 2 and (CurrentTimeDelta <= 0 or MagnitudeRatio / CurrentTimeDelta > 20) then return end
		p3.lastMovingTime = CurrentTime
		local DistanceScreens: number = p3.distanceScreens
		
		if DistanceScreens then
			p3.distanceScreens = DistanceScreens + MagnitudeRatio
		end
	end
	
	local _ = function()
		-- upvalues: Config (ref)
		local Config1 = Config
		Config = nil
		
		return if Config1 then {
			movingSeconds = Config1.lastMovingTime - Config1.startTime,
			distanceScreens = Config1.distanceScreens
		} else nil
	end
	
	local _ = function()
		-- upvalues: Count (ref), v2 (ref)
		Count = 0
		v2 = nil
	end
	
	local _ = function()
		-- upvalues: v1 (ref), NewMagnitude (ref)
		v1 = nil
		NewMagnitude = 0
	end
	
	local function stopInterval(p3)
		-- upvalues: LoggerModule (upval), JoinResult (copy), FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels (upval), Config (ref), Callback (copy), p1 (copy), Flag (ref), Count (ref), v2 (ref), v1 (ref), NewMagnitude (ref)
		LoggerModule:debug("Scroll {} stopping (reason={})", JoinResult.debugName, p3)
		
		if FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels then
			local Config1 = Config
			Config = nil
			local Config2 = if Config1 then {
				movingSeconds = Config1.lastMovingTime - Config1.startTime,
				distanceScreens = Config1.distanceScreens
			} else nil
			
			if Config2 then
				Callback(p1, Config2)
			else
				Callback(p1)
			end
		else
			Callback(p1)
		end
		Flag = false
		Count = 0
		v2 = nil
		v1 = nil
		NewMagnitude = 0
	end
	
	local _ = function(p3)
		-- upvalues: Count (ref), v2 (ref)
		Count = 0
		v2 = p3
	end
	
	local _ = function(p3): boolean
		-- upvalues: v1 (ref), NewMagnitude (ref), JoinResult (copy)
		if v1 ~= nil then
			NewMagnitude += math.abs(p3 - v1)
		end
		v1 = p3
		
		return JoinResult.minDistancePx <= NewMagnitude
	end
	
	local _ = function(PreviousPositionY)
		-- upvalues: LoggerModule (upval), JoinResult (copy), Callback1 (copy), p1 (copy), Flag (ref), FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels (upval), Config (ref), v1 (ref), NewMagnitude (ref), Count (ref), v2 (ref)
		LoggerModule:debug("Scroll {} starting", JoinResult.debugName)
		
		if not Callback1(p1) then return end
		Flag = true
		
		if FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels and JoinResult.trackMotion then
			local CurrentTime = tick()
			Config = {
				distanceScreens = 0,
				startTime = CurrentTime,
				previousTime = CurrentTime,
				previousPositionY = PreviousPositionY,
				lastMovingTime = CurrentTime
			}
		end
		v1 = nil
		NewMagnitude = 0
		Count = 0
		v2 = PreviousPositionY
	end
	
	local RenderSteppedConnection = RunService.RenderStepped:Connect(function()
		-- upvalues: Flag (ref), ScrollFrame (copy), v2 (ref), Count (ref), Config (ref), FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels (upval), JoinResult (copy), stopInterval (copy)
		if not Flag then return end
		local Y = ScrollFrame.CanvasPosition.Y
		
		if v2 == nil then
			v2 = Y
			Count = 0
			
			return
		end
		local Config1 = Config
		
		if FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels and Config1 then
			local CurrentTime = tick()
			local LastFrameTime: number = Config1.lastFrameTime
			
			if LastFrameTime then
				Config1.lastFrameGapSeconds = CurrentTime - LastFrameTime
			end
			Config1.lastFrameTime = CurrentTime
		end
		if math.abs(Y - v2) <= 0.5 then
			Count += 1
		else
			Count = 0
		end
		v2 = Y
		
		if JoinResult.stableFramesRequired <= Count then
			stopInterval("stableFrames")
		end
	end)
	
	return {
		onScrollTick = function()
			-- upvalues: ScrollFrame (copy), Flag (ref), v1 (ref), NewMagnitude (ref), JoinResult (copy), LoggerModule (upval), Callback1 (copy), p1 (copy), FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels (upval), Config (ref), Count (ref), v2 (ref), recordMotion (copy)
			local Y = ScrollFrame.CanvasPosition.Y
			
			if Flag then
				Count = 0
				v2 = Y
				
				if FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels and Config then
					recordMotion(Config, Y)
				end
				return
			else
				if v1 ~= nil then
					NewMagnitude += math.abs(Y - v1)
				end
				v1 = Y
				
				if NewMagnitude < JoinResult.minDistancePx then return end
				LoggerModule:debug("Scroll {} starting", JoinResult.debugName)
				
				if not Callback1(p1) then return end
				Flag = true
				
				if FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels and JoinResult.trackMotion then
					local CurrentTime = tick()
					Config = {
						distanceScreens = 0,
						startTime = CurrentTime,
						previousTime = CurrentTime,
						previousPositionY = Y,
						lastMovingTime = CurrentTime
					}
				end
				v1 = nil
				NewMagnitude = 0
				Count = 0
				v2 = Y
			end
		end,
		cleanup = function()
			-- upvalues: RenderSteppedConnection (copy), Flag (ref), LoggerModule (upval), JoinResult (copy), stopInterval (copy)
			if RenderSteppedConnection then
				RenderSteppedConnection:Disconnect()
			end
			if Flag then
				LoggerModule:debug("Scroll {} cleanup/unmount", JoinResult.debugName)
				stopInterval("cleanup")
			end
		end
	}
end