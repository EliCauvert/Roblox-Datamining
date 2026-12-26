-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local RunService = game:GetService("RunService")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local ReactModule = require(CorePackages.Packages.React)
local AbuseReportMenuScreenshotReduceMotionWaitFrames = game:DefineFastInt("AbuseReportMenuScreenshotReduceMotionWaitFrames", 20)
local AbuseReportMenuScreenshotWaitFrames = game:DefineFastInt("AbuseReportMenuScreenshotWaitFrames", 10)
local FFlagIEMTabFocusNav = require(CorePackages.Workspace.Packages.SharedFlags).FFlagIEMTabFocusNav
local UserGameSettings = UserSettings():GetService("UserGameSettings")

local function v8() --[[ Line: 14 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: UserGameSettings (copy), AbuseReportMenuScreenshotReduceMotionWaitFrames (copy), AbuseReportMenuScreenshotWaitFrames (copy)
	return if UserGameSettings.ReducedMotion then AbuseReportMenuScreenshotReduceMotionWaitFrames else AbuseReportMenuScreenshotWaitFrames
end

local function v9(): number --[[ Line: 21 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: UserGameSettings (copy), AbuseReportMenuScreenshotReduceMotionWaitFrames (copy), AbuseReportMenuScreenshotWaitFrames (copy)
	return if UserGameSettings.ReducedMotion then AbuseReportMenuScreenshotReduceMotionWaitFrames / 60 else AbuseReportMenuScreenshotWaitFrames / 60
end

return function(p1, p2, Callback, Callback3, Callback2, Callback1)
	-- upvalues: ReactModule (copy), FFlagIEMTabFocusNav (copy), GuiService (copy), RunService (copy), UserGameSettings (copy), AbuseReportMenuScreenshotReduceMotionWaitFrames (copy), AbuseReportMenuScreenshotWaitFrames (copy), v9 (copy), v8 (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseRefResult = if FFlagIEMTabFocusNav then ReactModule.useRef(nil) else nil
	ReactModule.useEffect(function()
		-- upvalues: p2 (copy), UseStateResult (copy), FFlagIEMTabFocusNav (upval), UseRefResult (copy), GuiService (upval), UseStateResult2 (copy), p1 (copy), Callback (copy), RunService (upval), Callback2 (copy), UserGameSettings (upval), AbuseReportMenuScreenshotReduceMotionWaitFrames (upval), AbuseReportMenuScreenshotWaitFrames (upval), Callback3 (copy), Callback1 (copy), v9 (upval), v8 (upval)
		if p2 then
			if UseStateResult then
				if FFlagIEMTabFocusNav and UseRefResult.current and UseRefResult.current:IsDescendantOf(game) then
					GuiService.SelectedCoreObject = UseRefResult.current
					UseRefResult.current = nil
				end
				UseStateResult2(false)
			else
				if p1 then
					if FFlagIEMTabFocusNav then
						UseRefResult.current = GuiService.SelectedCoreObject
					end
					UseStateResult2(true)
					Callback()
					local Connection = nil
					local Count = 0
					local Count1 = 0
					local Connection1 = nil
					local ClockTime = os.clock()
					Connection = RunService.Heartbeat:Connect(function()
						-- upvalues: Count (ref), Callback2 (upval), Connection (ref)
						if Count == 1 then
							Callback2()
							Connection:Disconnect()
						else
							Count += 1
						end
					end)
					Connection1 = RunService.Heartbeat:Connect(function()
						-- upvalues: ClockTime (copy), UserGameSettings (upval), AbuseReportMenuScreenshotReduceMotionWaitFrames (upval), AbuseReportMenuScreenshotWaitFrames (upval), Count1 (ref), Connection1 (ref), Callback3 (upval), v9 (upval), v8 (upval)
						if v9() <= os.clock() - ClockTime and v8() <= Count1 then
							Connection1:Disconnect()
							Callback3()
						else
							Count1 += 1
						end
					end)
				end
			end
		elseif not UseStateResult then
			Callback1()
		end
	end, { p2 })
end