-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local HttpService = game:GetService("HttpService")
local MemStorageService = game:GetService("MemStorageService")
local LoggingProtocolModule = require(script:FindFirstAncestor("AuthAnalytics").Parent.LoggingProtocol)
local TelemetryConfigsModule = require(script.Parent.TelemetryConfigs)

local function getWallClockMillis()
	return DateTime.now().UnixTimestampMillis
end

local function createTimeToLoginTracker(Default, p1, p2, p3)
	-- upvalues: getWallClockMillis (copy), MemStorageService (copy), HttpService (copy), TelemetryConfigsModule (copy)
	local Callback = p1 or getWallClockMillis
	local p4 = p2 or MemStorageService
	local p5 = p3 or HttpService
	
	local function readPendingAttempt()
		-- upvalues: p4 (copy), p5 (copy)
		local TimeToLoginPendingItem = p4:GetItem("TimeToLoginPending")
		
		if TimeToLoginPendingItem == nil or TimeToLoginPendingItem == "" then
			return nil
		end
		local Success, Result = pcall(function()
			-- upvalues: p5 (upval), TimeToLoginPendingItem (copy)
			return p5:JSONDecode(TimeToLoginPendingItem)
		end)
		
		if Success and type(Result) == "table" then
			local LoginType = Result.loginType
			local IdentifierType = Result.identifierType
			local StartTimeMillis = Result.startTimeMillis
			
			return if type(LoginType) == "string" and type(IdentifierType) == "string" and type(StartTimeMillis) == "number" then {
				loginType = LoginType,
				identifierType = IdentifierType,
				startTimeMillis = StartTimeMillis,
				twoStepVerification = Result.twoStepVerification == true
			} else nil
		else
			return nil
		end
	end
	
	local function writePendingAttempt(p6) --[[ Line: 94 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: p4 (copy), p5 (copy)
		p4:SetItem("TimeToLoginPending", p5:JSONEncode({
			loginType = p6.loginType,
			identifierType = p6.identifierType,
			startTimeMillis = p6.startTimeMillis,
			twoStepVerification = p6.twoStepVerification
		}))
	end
	
	local function pendingAgeMillis(p6) --[[ Line: 113 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Callback (copy)
		return Callback() - p6.startTimeMillis
	end
	
	local function reportInvalidDuration(p6, Reason)
		-- upvalues: Default (copy), TelemetryConfigsModule (upval)
		Default:logRobloxTelemetryCounter(TelemetryConfigsModule.TimeToLoginInvalidDurationConfig, 1, { loginType = p6.loginType, reason = Reason })
	end
	
	return {
		start = function(LoginType, p6)
			-- upvalues: Callback (copy), p4 (copy), p5 (copy), writePendingAttempt (copy)
			if LoginType ~= nil and LoginType ~= "" then
				local Data = {
					twoStepVerification = false,
					loginType = LoginType,
					identifierType = p6 or "Unknown",
					startTimeMillis = Callback()
				}
				writePendingAttempt(Data)
			end
		end,
		markTwoStepVerification = function()
			-- upvalues: readPendingAttempt (copy), p4 (copy), p5 (copy), writePendingAttempt (copy)
			local PendingAttempt = readPendingAttempt()
			
			if PendingAttempt ~= nil and not PendingAttempt.twoStepVerification then
				PendingAttempt.twoStepVerification = true
				writePendingAttempt(PendingAttempt)
			end
		end,
		cancel = function()
			-- upvalues: p4 (copy)
			p4:SetItem("TimeToLoginPending", "")
		end,
		finish = function()
			-- upvalues: readPendingAttempt (copy), p4 (copy), Callback (copy), Default (copy), TelemetryConfigsModule (upval), pendingAgeMillis (copy)
			local PendingAttempt = readPendingAttempt()
			
			if PendingAttempt == nil then return end
			p4:SetItem("TimeToLoginPending", "")
			local PendingAgeMillisResult: number = pendingAgeMillis(PendingAttempt)
			
			if PendingAgeMillisResult < 0 then
				Default:logRobloxTelemetryCounter(TelemetryConfigsModule.TimeToLoginInvalidDurationConfig, 1, {
					reason = "negative",
					loginType = PendingAttempt.loginType
				})
				
				return
			end
			if PendingAgeMillisResult > 600000 then
				Default:logRobloxTelemetryCounter(TelemetryConfigsModule.TimeToLoginInvalidDurationConfig, 1, { reason = "stale", loginType = PendingAttempt.loginType })
			else
				Default:logRobloxTelemetryStat(TelemetryConfigsModule.TimeToLoginStatConfig, math.floor(PendingAgeMillisResult), {
					loginType = PendingAttempt.loginType,
					identifierType = PendingAttempt.identifierType,
					twoStepVerification = tostring(PendingAttempt.twoStepVerification)
				})
			end
		end
	}
end

return {
	create = createTimeToLoginTracker,
	default = createTimeToLoginTracker(LoggingProtocolModule.default)
}