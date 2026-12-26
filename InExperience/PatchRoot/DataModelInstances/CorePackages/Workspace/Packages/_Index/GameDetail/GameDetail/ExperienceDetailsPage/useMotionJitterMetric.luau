-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local Parent = script:FindFirstAncestor("GameDetail").Parent
local RunService = game:GetService("RunService")
local TelemetryService = game:GetService("TelemetryService")
local ReactModule = require(Parent.React)
local Logger = require(Parent.Loggers).Logger
local ExperienceDetailsMotionJitterHundredthsPercent = game:DefineFastInt("ExperienceDetailsMotionJitterHundredthsPercent", 0)
local Data = {
	eventName = "ExperienceDetailsMotionJitterPercent",
	description = "Reverse movement as a percentage of total experience details surface motion",
	backends = { "RobloxTelemetryStat" },
	throttlingPercentage = ExperienceDetailsMotionJitterHundredthsPercent,
	lastUpdated = { 2026, 6, 18 }
}

local function readPositionY(Current, p1) --[[ Line: 32 | Recovered 1 call inlined by the compiler ]]
	return Current[p1].Y
end

local function logMotionJitter(p1, Surface, p2)
	-- upvalues: Logger (copy), TelemetryService (copy), Data (copy)
	Logger:info("[useMotionJitterMetric] Logging motion jitter")
	
	if p2 == "settled" then
		TelemetryService:LogStat(Data, {
			standardizedFields = { Enum.TelemetryStandardizedField.AddOsInfo },
			customFields = { surface = Surface }
		}, p1.jitterPx * 100 / p1.travelPx)
	else
		Logger:warning("[useMotionJitterMetric] Should only log motion jitter for reason: settled")
	end
end

return function(p1, Surface, p2, p3)
	-- upvalues: ReactModule (copy), ExperienceDetailsMotionJitterHundredthsPercent (copy), Logger (copy), logMotionJitter (copy), RunService (copy), readPositionY (copy)
	ReactModule.useEffect(function()
		-- upvalues: ExperienceDetailsMotionJitterHundredthsPercent (upval), Logger (upval), logMotionJitter (upval), Surface (copy), RunService (upval), p1 (copy), p3 (copy), p2 (copy), readPositionY (upval)
		if ExperienceDetailsMotionJitterHundredthsPercent <= 0 then return end
		local v1 = nil
		local Config = nil
		
		local function flushMotion(Text) --[[ Line: 66 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: Logger (upval), Config (ref), logMotionJitter (upval), Surface (upval)
			Logger:info("[useMotionJitterMetric] Flushing motion metric for reason: " .. Text)
			
			if Config then
				logMotionJitter(Config, Surface, Text)
				Config = nil
			end
		end
		
		local Connection = nil
		Connection = RunService.RenderStepped:Connect(function()
			-- upvalues: p1 (upval), Logger (upval), Config (ref), Surface (upval), v1 (ref), p3 (upval), logMotionJitter (upval), Connection (ref), p2 (upval), flushMotion (copy), readPositionY (upval)
			local Current = p1.current
			
			if Current then
				local PositionY: number = readPositionY(Current, p3)
				
				if v1 ~= nil then
					local Value = PositionY - v1
					v1 = PositionY
					
					if math.abs(Value) <= 0.5 then
						if Config then
							local Config1 = Config
							Config1.settledFrames += 1
							
							if Config.settledFrames >= 6 then
								flushMotion("settled")
								if Connection then
									Connection:Disconnect()
								end
							end
						end
						return
					else
						if not Config then
							Config = { jitterPx = 0, travelPx = 0, settledFrames = 0 }
						end
						local Config2 = Config
						Config2.travelPx += math.abs(Value)
						Config2.settledFrames = 0
						
						if Value * (if p2 then 1 else -1) < -0.5 then
							Config2.jitterPx += math.abs(Value)
						end
						return
					end
				elseif PositionY >= 0 then
					v1 = PositionY
				end
			else
				Logger:info("[useMotionJitterMetric] Flushing motion metric for reason: missingContent")
				
				if Config then
					Logger:info("[useMotionJitterMetric] Logging motion jitter")
					Logger:warning("[useMotionJitterMetric] Should only log motion jitter for reason: settled")
					Config = nil
				end
				v1 = nil
			end
		end)
		
		return function()
			-- upvalues: Logger (upval), Config (ref), Surface (upval), Connection (ref)
			Logger:info("[useMotionJitterMetric] Flushing motion metric for reason: unmount")
			
			if Config then
				Logger:info("[useMotionJitterMetric] Logging motion jitter")
				Logger:warning("[useMotionJitterMetric] Should only log motion jitter for reason: settled")
				Config = nil
			end
			if Connection then
				Connection:Disconnect()
			end
		end
	end, { p1, Surface, p2, p3 })
end