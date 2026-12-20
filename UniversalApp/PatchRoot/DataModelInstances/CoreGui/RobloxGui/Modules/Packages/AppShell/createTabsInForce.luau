local Parent = script:FindFirstAncestor("AppShell").Parent
local SignalsModule = require(Parent.Signals)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)

return function(p1)
	-- upvalues: SignalsModule (copy), TypedTutilsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(p1.read())
	local Effect = nil
	
	local function _()
		-- upvalues: p1 (copy), TypedTutilsModule (upval), Signal (copy), Signal2 (copy)
		local ReadResult = p1.read()
		
		if not TypedTutilsModule.shallowEqual(ReadResult, Signal(false)) then
			Signal2(ReadResult)
		end
	end
	
	local function stop()
		-- upvalues: Effect (ref)
		local Callback: () -> () = Effect
		Effect = nil
		
		if Callback then
			Callback()
		end
	end
	
	return {
		tabsEnabled = Signal,
		atSignIn = function(p2)
			-- upvalues: Effect (ref), p1 (copy), TypedTutilsModule (upval), Signal (copy), Signal2 (copy), SignalsModule (upval)
			local Callback: () -> () = Effect
			Effect = nil
			
			if Callback then
				Callback()
			end
			local ReadResult = p1.read()
			
			if not TypedTutilsModule.shallowEqual(ReadResult, Signal(false)) then
				Signal2(ReadResult)
			end
			if p2 ~= nil and p1.policyUserId(false) ~= p2 then
				local Flag = false
				Effect = SignalsModule.createEffect(function(p3)
					-- upvalues: Flag (ref), p1 (upval), p2 (copy), TypedTutilsModule (upval), Signal (upval), Signal2 (upval)
					if Flag then return end
					if p1.policyUserId(p3) ~= p2 then return end
					Flag = true
					local ReadResult = p1.read()
					
					if not TypedTutilsModule.shallowEqual(ReadResult, Signal(false)) then
						Signal2(ReadResult)
					end
				end)
				
				return
			end
		end,
		atUserLeft = stop,
		dispose = stop
	}
end