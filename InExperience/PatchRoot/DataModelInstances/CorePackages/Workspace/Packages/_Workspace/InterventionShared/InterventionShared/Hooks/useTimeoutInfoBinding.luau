-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local InterventionShared = script:FindFirstAncestor("InterventionShared")
local Parent = InterventionShared.Parent
local RunService = game:GetService("RunService")
local ReactModule = require(Parent.React)
local UseBindingFunction = ReactModule.useBinding
local UseEffectFunction = ReactModule.useEffect
local DetermineChatTimeoutInfoModule = require(InterventionShared.Utils.determineChatTimeoutInfo)

return function(p1, p2)
	-- upvalues: UseBindingFunction (copy), UseEffectFunction (copy), DetermineChatTimeoutInfoModule (copy), RunService (copy)
	local UseBindingResult, UseBindingResult2 = UseBindingFunction("")
	local UseBindingResult1, UseBindingResult2_1 = UseBindingFunction("")
	local _DateTime = if p1 and p1 ~= "" then DateTime.fromIsoDate(p1) else nil
	UseEffectFunction(function()
		-- upvalues: DetermineChatTimeoutInfoModule (upval), _DateTime (copy), p2 (copy), UseBindingResult2 (copy), UseBindingResult2_1 (copy)
		local _, DetermineChatTimeoutInfoModuleResult2, DetermineChatTimeoutInfoModuleResult3 = DetermineChatTimeoutInfoModule(_DateTime, p2)
		UseBindingResult2(DetermineChatTimeoutInfoModuleResult2)
		UseBindingResult2_1(DetermineChatTimeoutInfoModuleResult3)
	end, { _DateTime, p2 })
	UseEffectFunction(function()
		-- upvalues: _DateTime (copy), RunService (upval), DetermineChatTimeoutInfoModule (upval), p2 (copy), UseBindingResult2 (copy), UseBindingResult2_1 (copy)
		local Connection = nil
		
		if _DateTime == nil then return end
		if _DateTime.UnixTimestamp - DateTime.now().UnixTimestamp <= 0 then return end
		local A = 0
		Connection = RunService.Heartbeat:Connect(function()
			-- upvalues: A (ref), DetermineChatTimeoutInfoModule (upval), _DateTime (upval), p2 (upval), UseBindingResult2 (upval), UseBindingResult2_1 (upval), Connection (ref)
			local ClockTime = os.clock()
			
			if ClockTime - A < 1 then return end
			A = ClockTime
			local DetermineChatTimeoutInfoModuleResult, DetermineChatTimeoutInfoModuleResult2, DetermineChatTimeoutInfoModuleResult3 = DetermineChatTimeoutInfoModule(_DateTime, p2)
			UseBindingResult2(DetermineChatTimeoutInfoModuleResult2)
			UseBindingResult2_1(DetermineChatTimeoutInfoModuleResult3)
			
			if DetermineChatTimeoutInfoModuleResult <= 0 and Connection then
				Connection:Disconnect()
			end
		end)
		
		return function()
			-- upvalues: Connection (ref)
			if Connection then
				Connection:Disconnect()
			end
		end
	end, { _DateTime })
	
	return {
		heading = UseBindingResult,
		description = UseBindingResult1
	}
end