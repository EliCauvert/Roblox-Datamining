-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local ExperienceService = require(Parent.ExperienceService).ExperienceService
local ReactModule = require(Parent.React)
local UseMomentsTabIsVisibleModule = require(Moments.Hooks.useMomentsTabIsVisible)
local SendrPostOutcomeToastModule = require(script.Parent.sendrPostOutcomeToast)

return function()
	-- upvalues: ReactModule (copy), UseMomentsTabIsVisibleModule (copy), ExperienceService (copy), SendrPostOutcomeToastModule (copy)
	local UseRefResult = ReactModule.useRef(false)
	UseRefResult.current = UseMomentsTabIsVisibleModule()
	ReactModule.useEffect(function()
		-- upvalues: ExperienceService (upval), SendrPostOutcomeToastModule (upval), UseRefResult (copy)
		local Flag = false
		local RegisterForExperienceJoinResult = ExperienceService:RegisterForExperienceJoin(function()
			-- upvalues: Flag (ref)
			Flag = true
		end)
		local RegisterForExperienceLeaveResult = ExperienceService:RegisterForExperienceLeave(function()
			-- upvalues: Flag (ref)
			Flag = false
		end)
		local ListenResult = SendrPostOutcomeToastModule.listen(function(p1)
			-- upvalues: Flag (ref), UseRefResult (upval)
			require(script.Parent.handlePostOutcomeToast)(p1, function()
				-- upvalues: Flag (upval), UseRefResult (upval)
				return if Flag then "in_experience" elseif UseRefResult.current then nil else "off_tab"
			end)
		end)
		
		return function()
			-- upvalues: ListenResult (copy), RegisterForExperienceJoinResult (copy), RegisterForExperienceLeaveResult (copy)
			ListenResult()
			
			if RegisterForExperienceJoinResult then
				RegisterForExperienceJoinResult:Disconnect()
			end
			if RegisterForExperienceLeaveResult then
				RegisterForExperienceLeaveResult:Disconnect()
			end
		end
	end, {})
	
	return nil
end