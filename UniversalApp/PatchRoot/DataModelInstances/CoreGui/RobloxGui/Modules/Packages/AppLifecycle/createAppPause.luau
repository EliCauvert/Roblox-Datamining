local SignalsModule = require(script:FindFirstAncestor("AppLifecycle").Parent.Signals)

return function(p1)
	-- upvalues: SignalsModule (copy)
	local t = {}
	local Signal, Signal2 = SignalsModule.createSignal(true)
	
	local function _(Key)
		-- upvalues: t (copy), Signal2 (copy)
		t[Key] = true
		Signal2(false)
	end
	
	local _ = function(List)
		-- upvalues: t (copy), Signal2 (copy)
		for _, value in List do
			t[value] = nil
		end
		for _ in t do
			return
		end
		Signal2(true)
	end
	
	local Flag = true
	
	if p1.lifecycle.isInExperience(false) then
		t.inExperience = true
		Signal2(false)
	end
	if not p1.lifecycle.isAppVisible(false) then
		Flag = false
		t.background = true
		Signal2(false)
	end
	local Effect = SignalsModule.createEffect(function(p2)
		-- upvalues: p1 (copy), Flag (ref), t (copy), Signal2 (copy)
		local IsAppVisible = p1.lifecycle.isAppVisible(p2)
		
		if IsAppVisible ~= Flag then
			Flag = IsAppVisible
			
			if IsAppVisible then
				for _, value in { "background" } do
					t[value] = nil
				end
				for _ in t do
					return
				end
				Signal2(true)
				
				return
			else
				t.background = true
				Signal2(false)
			end
		end
	end)
	local IsInExperience = p1.lifecycle.isInExperience(false)
	local Effect1 = SignalsModule.createEffect(function(p3)
		-- upvalues: p1 (copy), IsInExperience (ref), t (copy), Signal2 (copy)
		local IsInExperience1 = p1.lifecycle.isInExperience(p3)
		
		if IsInExperience1 and not IsInExperience then
			t.inExperience = true
			Signal2(false)
		end
		IsInExperience = IsInExperience1
	end)
	local OnExperienceLeaveResult = p1.lifecycle.onExperienceLeave(function()
		-- upvalues: t (copy), Signal2 (copy)
		for _, value in { "inExperience", "background" } do
			t[value] = nil
		end
		for _ in t do
			return
		end
		Signal2(true)
	end)
	
	return {
		isActive = Signal,
		dispose = function()
			-- upvalues: OnExperienceLeaveResult (copy), Effect1 (copy), Effect (copy)
			OnExperienceLeaveResult()
			Effect1()
			Effect()
		end
	}
end