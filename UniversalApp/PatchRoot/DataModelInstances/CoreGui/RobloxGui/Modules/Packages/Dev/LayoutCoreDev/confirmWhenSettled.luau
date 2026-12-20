local RunService = game:GetService("RunService")
local TypedTutilsModule = require(script:FindFirstAncestor("LayoutCoreDev").Parent.Parent.TypedTutils.TypedTutils)
local SettleSecModule = require(script.Parent.settleSec)

local function preRenderFrames(Callback)
	-- upvalues: RunService (copy)
	local PreRenderConnection = RunService.PreRender:Connect(Callback)
	
	return function()
		-- upvalues: PreRenderConnection (copy)
		PreRenderConnection:Disconnect()
	end
end

return function(Callback1, Callback2, p1)
	-- upvalues: preRenderFrames (copy), TypedTutilsModule (copy), SettleSecModule (copy)
	local Callback3 = p1 or preRenderFrames
	local Callback: (() -> ())? = nil
	local v1 = nil
	local Total = 0
	local Count = 0
	
	local function check(Amount: number)
		-- upvalues: Callback1 (copy), Callback (ref), v1 (ref), TypedTutilsModule (upval), Total (ref), SettleSecModule (upval), Count (ref), Callback2 (copy)
		local CallbackResult = Callback1()
		
		if CallbackResult == nil then
			if Callback ~= nil then
				Callback()
				Callback = nil
			end
			v1 = nil
			
			return
		else
			if v1 == nil or not TypedTutilsModule.shallowEqual(CallbackResult, v1) then
				v1 = CallbackResult
				Total = 0
				Count = 0
			else
				Total += Amount
				
				if SettleSecModule <= Total then
					Count += 1
				end
				if Count >= 2 then
					if Callback ~= nil then
						Callback()
						Callback = nil
					end
					v1 = nil
					Callback2(CallbackResult)
					
					return
				end
			end
		end
	end
	
	return {
		notify = function()
			-- upvalues: v1 (ref), Callback1 (copy), Total (ref), Count (ref), Callback (ref), Callback3 (copy), check (copy)
			v1 = Callback1()
			Total = 0
			Count = 0
			
			if v1 ~= nil and Callback == nil then
				Callback = Callback3(check)
			end
		end,
		cancel = function()
			-- upvalues: Callback (ref), v1 (ref)
			if Callback ~= nil then
				Callback()
				Callback = nil
			end
			v1 = nil
		end
	}
end