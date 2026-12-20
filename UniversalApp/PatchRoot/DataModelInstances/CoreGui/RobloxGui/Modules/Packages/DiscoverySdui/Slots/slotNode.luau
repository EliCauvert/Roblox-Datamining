local Parent = script:FindFirstAncestor("DiscoverySdui").Parent
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)

local function v3(_)
	return function() end
end

return function(p1, p2, p3, Callback, Callback1)
	-- upvalues: v3 (copy), TypedTutilsModule (copy), SignalsExperimentalModule (copy), ChildNodeFunction (copy)
	local v1 = nil
	
	return function(p4)
		-- upvalues: v1 (ref), v3 (upval), p2 (copy), Callback (copy), p3 (copy), Callback1 (copy), TypedTutilsModule (upval), SignalsExperimentalModule (upval), ChildNodeFunction (upval), p1 (copy)
		local Callback2 = v1
		
		if Callback2 ~= nil then
			return Callback2(p4)
		end
		local Flag = false
		local P4 = p4 or v3
		local Nested = p2.childConfigs(P4).nested
		
		if Callback(P4) then
			Flag = true
		else
			for _, value in p3 do
				if Nested[value] ~= nil then
					Flag = true
					break
				end
			end
		end
		if Flag then
			local v2 = nil
			
			local function slotInputs(p5)
				-- upvalues: Callback1 (upval), v3 (upval), v2 (ref), TypedTutilsModule (upval)
				local CallbackResult = Callback1(p5 or v3)
				local v3 = v2
				
				if CallbackResult == nil or v3 == nil then
					v2 = CallbackResult
					
					return CallbackResult
				end
				local ExtraLocalProps = CallbackResult.extraLocalProps
				local ExtraLocalProps1 = v3.extraLocalProps
				
				if ExtraLocalProps ~= nil and ExtraLocalProps1 ~= nil and ExtraLocalProps ~= ExtraLocalProps1 and TypedTutilsModule.shallowEqual(ExtraLocalProps, ExtraLocalProps1) then
					CallbackResult.extraLocalProps = ExtraLocalProps1
				end
				if not TypedTutilsModule.shallowEqual(CallbackResult, v3) then
					v2 = CallbackResult
				end
				return v2
			end
			
			SignalsExperimentalModule.batch(function()
				-- upvalues: v1 (upval), ChildNodeFunction (upval), p1 (upval), slotInputs (copy)
				v1 = ChildNodeFunction(p1, slotInputs)
			end)
			local Callback3 = v1
			
			return if Callback3 == nil then nil else Callback3(p4)
		else
			return nil
		end
	end
end