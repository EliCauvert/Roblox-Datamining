-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local ReactModule = require(script:FindFirstAncestor("MomentsCommon").Parent.React)
local UserInputService = game:GetService("UserInputService")
local UseEffectFunction = ReactModule.useEffect
local UseStateFunction = ReactModule.useState

return function(p1)
	-- upvalues: UseStateFunction (copy), UseEffectFunction (copy), UserInputService (copy)
	local UseStateResult, UseStateResult2 = UseStateFunction(false)
	UseEffectFunction(function()
		-- upvalues: p1 (copy), UseStateResult2 (copy), UserInputService (upval)
		if p1 then
			local T = {}
			
			local function refreshFromActiveTouches() --[[ Line: 39 | Recovered 2 calls inlined by the compiler ]]
				-- upvalues: T (copy), UseStateResult2 (upval)
				local Count = 0
				
				for _ in T do
					Count += 1
				end
				UseStateResult2(Count >= 2)
			end
			
			local TouchStartedConnection = UserInputService.TouchStarted:Connect(function(Touch)
				-- upvalues: T (copy), UseStateResult2 (upval), refreshFromActiveTouches (copy)
				T[Touch] = true
				refreshFromActiveTouches()
			end)
			local TouchEndedConnection = UserInputService.TouchEnded:Connect(function(Hit)
				-- upvalues: T (copy), UseStateResult2 (upval), refreshFromActiveTouches (copy)
				T[Hit] = nil
				refreshFromActiveTouches()
			end)
			
			return function()
				-- upvalues: TouchStartedConnection (copy), TouchEndedConnection (copy)
				TouchStartedConnection:Disconnect()
				TouchEndedConnection:Disconnect()
			end
		else
			UseStateResult2(false)
			
			return nil
		end
	end, { p1 })
	
	return UseStateResult
end