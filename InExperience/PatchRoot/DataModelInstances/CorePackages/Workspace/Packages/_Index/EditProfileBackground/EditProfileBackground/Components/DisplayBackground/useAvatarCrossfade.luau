-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local ReactModule = require(script:FindFirstAncestor("EditProfileBackground").Parent.React)
local AvatarCrossfadeTimelineModule = require(script.Parent.AvatarCrossfadeTimeline)
local RunService = game:GetService("RunService")

return function(p1)
	-- upvalues: RunService (copy), ReactModule (copy), AvatarCrossfadeTimelineModule (copy)
	local RunService1 = p1.runService or RunService
	local IsRevealed = p1.isRevealed
	local IsReducedMotion = p1.isReducedMotion
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(1)
	local UseBindingResult1, UseBindingResult2_1 = ReactModule.useBinding(1)
	local UseStateResult, UseStateResult2 = ReactModule.useState(true)
	local UseRefResult = ReactModule.useRef(0)
	local UseRefResult1 = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: IsRevealed (copy), UseRefResult1 (copy), UseRefResult (copy), UseBindingResult2 (copy), UseStateResult2 (copy), RunService1 (copy), AvatarCrossfadeTimelineModule (upval), IsReducedMotion (copy), UseBindingResult2_1 (copy)
		if IsRevealed then
			if UseRefResult1.current == nil then
				UseRefResult1.current = UseRefResult.current
			end
		else
			UseRefResult.current = 0
			UseRefResult1.current = nil
			UseBindingResult2(1)
			UseStateResult2(true)
		end
		local Connection = nil
		Connection = RunService1.RenderStepped:Connect(function(DeltaTime)
			-- upvalues: UseRefResult (upval), AvatarCrossfadeTimelineModule (upval), UseRefResult1 (upval), IsReducedMotion (upval), UseBindingResult2 (upval), UseBindingResult2_1 (upval), Connection (ref), UseStateResult2 (upval)
			UseRefResult.current += DeltaTime
			local SampleResult = AvatarCrossfadeTimelineModule.sample(UseRefResult.current, UseRefResult1.current, IsReducedMotion)
			UseBindingResult2(SampleResult.avatarTransparency)
			UseBindingResult2_1(SampleResult.standInTransparency)
			
			if SampleResult.isSettled then
				Connection:Disconnect()
				UseStateResult2(false)
			end
		end)
		
		return function()
			-- upvalues: Connection (ref)
			Connection:Disconnect()
		end
	end, { IsRevealed, IsReducedMotion, RunService1 })
	
	return {
		avatarTransparency = UseBindingResult,
		standInTransparency = UseBindingResult1,
		isStandInShown = UseStateResult
	}
end