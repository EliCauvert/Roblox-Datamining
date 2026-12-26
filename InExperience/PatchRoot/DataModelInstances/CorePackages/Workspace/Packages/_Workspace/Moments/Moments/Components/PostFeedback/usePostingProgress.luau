-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local RunService = game:GetService("RunService")
local ReactModule = require(Parent.React)
local EstimatePostingProgressModule = require(Moments.Components.PostFeedback.estimatePostingProgress)
game:DefineFastInt("MomentsPostingProgressSeconds", 100)
game:DefineFastInt("MomentsPostingProgressTargetPercent", 90)

local function getPercent(p1) --[[ Line: 20 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: EstimatePostingProgressModule (copy)
	return if p1 == nil then 0 else EstimatePostingProgressModule(os.clock(), p1, game:GetFastInt("MomentsPostingProgressSeconds"), game:GetFastInt("MomentsPostingProgressTargetPercent") / 100) * 100
end

return function(p1)
	-- upvalues: ReactModule (copy), EstimatePostingProgressModule (copy), RunService (copy), getPercent (copy)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(getPercent(p1))
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseBindingResult2 (copy), EstimatePostingProgressModule (upval), RunService (upval), getPercent (upval)
		if p1 == nil then
			return nil
		else
			UseBindingResult2(getPercent(p1))
			local HeartbeatConnection = RunService.Heartbeat:Connect(function()
				-- upvalues: UseBindingResult2 (upval), p1 (upval), EstimatePostingProgressModule (upval), getPercent (upval)
				UseBindingResult2(getPercent(p1))
			end)
			
			return function()
				-- upvalues: HeartbeatConnection (copy)
				HeartbeatConnection:Disconnect()
			end
		end
	end, { p1 })
	
	return if p1 == nil then nil else UseBindingResult
end