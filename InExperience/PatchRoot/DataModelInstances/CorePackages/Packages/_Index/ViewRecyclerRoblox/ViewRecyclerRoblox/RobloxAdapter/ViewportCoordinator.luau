-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.6ms ]]

local ViewRecyclerRoblox = script:FindFirstAncestor("ViewRecyclerRoblox")
local _ = require(ViewRecyclerRoblox.Parent.ViewRecycler)
local SignalsExperimentalModule = require(ViewRecyclerRoblox.Parent.SignalsExperimental)
local AxisMapModule = require(ViewRecyclerRoblox.RobloxAdapter.axisMap)
local RunService = game:GetService("RunService")

local function disconnectAll(Tbl) --[[ Line: 34 | Recovered 4 calls inlined by the compiler ]]
	for _, Connection in Tbl do
		Connection:Disconnect()
	end
	table.clear(Tbl)
end

return {
	new = function(p1)
		-- upvalues: AxisMapModule (copy), SignalsExperimentalModule (copy), RunService (copy), disconnectAll (copy)
		local Axis = p1.axis
		local ActivationMargin = p1.activationMargin or 0
		local RetentionMargin = p1.retentionMargin or ActivationMargin
		assert(ActivationMargin >= 0, "activationMargin must be non-negative")
		assert(ActivationMargin <= RetentionMargin, "retentionMargin must be at least activationMargin")
		local v1 = nil
		local List = {}
		local T = {}
		local Tbl = {}
		local HeartbeatConnection = nil
		local Flag = false
		
		local function updateTargetGeometry(p2)
			-- upvalues: v1 (ref), AxisMapModule (upval), Axis (copy)
			local Frame = v1
			
			if Frame == nil or not p2.target:IsDescendantOf(Frame) then
				p2.contentStart = nil
				p2.contentEnd = nil
			else
				local MainOfResult = AxisMapModule.mainOf(Frame.CanvasPosition, Axis)
				local MainOfResult1 = AxisMapModule.mainOf(Frame.AbsolutePosition, Axis)
				local MainOfResultDelta = MainOfResult + AxisMapModule.mainOf(p2.target.AbsolutePosition, Axis) - MainOfResult1
				p2.contentStart = MainOfResultDelta
				p2.contentEnd = MainOfResultDelta + AxisMapModule.mainOf(p2.target.AbsoluteSize, Axis)
			end
		end
		
		local function dispatch(p2, p3)
			-- upvalues: SignalsExperimentalModule (upval)
			if p2 ~= nil or p3 ~= nil then
				SignalsExperimentalModule.batch(function()
					-- upvalues: p2 (copy), p3 (copy)
					if p2 ~= nil then
						for _, Value in p2 do
							Value.setActive(false)
						end
					end
					if p3 ~= nil then
						for _, Value1 in p3 do
							Value1.setActive(true)
						end
					end
				end)
			end
		end
		
		local function deactivateAll()
			-- upvalues: T (copy), SignalsExperimentalModule (upval)
			local List = nil
			
			for _, Value in T do
				if Value.active then
					Value.active = false
					List = List or {}
					table.insert(List, Value)
				end
			end
			if List ~= nil then
				local v2 = nil
				SignalsExperimentalModule.batch(function()
					-- upvalues: List (copy), v2 (copy)
					if List ~= nil then
						for _, Value in List do
							Value.setActive(false)
						end
					end
					if v2 ~= nil then
						for _, Value1 in v2 do
							Value1.setActive(true)
						end
					end
				end)
			end
		end
		
		local function evaluate()
			-- upvalues: Flag (ref), v1 (ref), deactivateAll (copy), AxisMapModule (upval), Axis (copy), T (copy), RetentionMargin (copy), ActivationMargin (copy), SignalsExperimentalModule (upval)
			if Flag then return end
			local ScrollFrame = v1
			
			if ScrollFrame == nil then
				deactivateAll()
				
				return
			end
			local MainOfResult = AxisMapModule.mainOf(ScrollFrame.CanvasPosition, Axis)
			local NewMainOfResult = MainOfResult + AxisMapModule.mainOf(ScrollFrame.AbsoluteWindowSize, Axis)
			local List1 = nil
			local List = nil
			
			for _, Value in T do
				local Active = false
				local ContentStart = Value.contentStart
				local ContentEnd = Value.contentEnd
				
				if ContentStart ~= nil and ContentEnd ~= nil then
					local RetentionMargin1 = if Value.active then RetentionMargin else ActivationMargin
					Active = MainOfResult - RetentionMargin1 < ContentEnd and ContentStart < NewMainOfResult + RetentionMargin1
				end
				if Active ~= Value.active then
					Value.active = Active
					
					if Active then
						List = List or {}
						table.insert(List, Value)
					else
						List1 = List1 or {}
						table.insert(List1, Value)
					end
				end
			end
			if List1 ~= nil or List ~= nil then
				SignalsExperimentalModule.batch(function()
					-- upvalues: List1 (copy), List (copy)
					if List1 ~= nil then
						for _, Value in List1 do
							Value.setActive(false)
						end
					end
					if List ~= nil then
						for _, Value1 in List do
							Value1.setActive(true)
						end
					end
				end)
			end
		end
		
		local function scheduleSettledEvaluation(Key)
			-- upvalues: Flag (ref), Tbl (copy), HeartbeatConnection (ref), RunService (upval), T (copy), updateTargetGeometry (copy), evaluate (copy)
			if Flag then return end
			if Key ~= nil then
				Tbl[Key] = true
			end
			if HeartbeatConnection == nil then
				HeartbeatConnection = RunService.Heartbeat:Connect(function()
					-- upvalues: HeartbeatConnection (upval), Flag (upval), Tbl (upval), T (upval), updateTargetGeometry (upval), evaluate (upval)
					local Connection = HeartbeatConnection
					HeartbeatConnection = nil
					
					if Connection ~= nil then
						Connection:Disconnect()
					end
					if Flag then return end
					for i in Tbl do
						Tbl[i] = nil
						
						if T[i.target] == i then
							updateTargetGeometry(i)
						end
					end
					evaluate()
				end)
			end
		end
		
		local _ = nil
		
		local function SetViewport(Object)
			-- upvalues: Flag (ref), v1 (ref), List (copy), deactivateAll (copy), evaluate (copy), scheduleSettledEvaluation (copy), SetViewport (ref), T (copy), updateTargetGeometry (copy), disconnectAll (upval)
			if Flag or Object == v1 then return end
			disconnectAll(List)
			deactivateAll()
			v1 = Object
			
			if Object == nil then return end
			table.insert(List, Object:GetPropertyChangedSignal("CanvasPosition"):Connect(evaluate))
			table.insert(List, Object:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(scheduleSettledEvaluation))
			table.insert(List, Object.Destroying:Connect(function()
				-- upvalues: SetViewport (upval)
				SetViewport(nil)
			end))
			
			for _, Value in T do
				updateTargetGeometry(Value)
			end
			evaluate()
		end
		
		return {
			setViewport = SetViewport,
			register = function(Object, SetActive)
				-- upvalues: Flag (ref), T (copy), SignalsExperimentalModule (upval), Tbl (copy), HeartbeatConnection (ref), RunService (upval), updateTargetGeometry (copy), evaluate (copy), disconnectAll (upval)
				if Flag then
					return function() end
				else
					assert(T[Object] == nil, "target is already registered")
					local Data = {
						active = false,
						contentStart = nil,
						contentEnd = nil,
						target = Object,
						setActive = SetActive,
						connections = {}
					}
					T[Object] = Data
					local Flag1 = false
					
					local function unregister()
						-- upvalues: Flag1 (ref), T (upval), Object (copy), Data (copy), SignalsExperimentalModule (upval), disconnectAll (upval)
						if Flag1 then return end
						Flag1 = true
						
						if T[Object] ~= Data then return end
						T[Object] = nil
						local Connections = Data.connections
						disconnectAll(Connections)
						if Data.active then
							Data.active = false
							local List = { Data }
							
							if List == nil then return end
							local v3 = nil
							SignalsExperimentalModule.batch(function()
								-- upvalues: List (copy), v3 (copy)
								if List ~= nil then
									for _, Value in List do
										Value.setActive(false)
									end
								end
								if v3 ~= nil then
									for _, Value1 in v3 do
										Value1.setActive(true)
									end
								end
							end)
						end
					end
					
					local function updateGeometry()
						-- upvalues: Data (copy), Flag (upval), Tbl (upval), HeartbeatConnection (upval), RunService (upval), T (upval), updateTargetGeometry (upval), evaluate (upval)
						if Flag then return end
						if Data ~= nil then
							Tbl[Data] = true
						end
						if HeartbeatConnection == nil then
							HeartbeatConnection = RunService.Heartbeat:Connect(function()
								-- upvalues: HeartbeatConnection (upval), Flag (upval), Tbl (upval), T (upval), updateTargetGeometry (upval), evaluate (upval)
								local Connection = HeartbeatConnection
								HeartbeatConnection = nil
								
								if Connection ~= nil then
									Connection:Disconnect()
								end
								if Flag then return end
								for i in Tbl do
									Tbl[i] = nil
									
									if T[i.target] == i then
										updateTargetGeometry(i)
									end
								end
								evaluate()
							end)
						end
					end
					
					table.insert(Data.connections, Object:GetPropertyChangedSignal("AbsolutePosition"):Connect(updateGeometry))
					table.insert(Data.connections, Object:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateGeometry))
					table.insert(Data.connections, Object.Destroying:Connect(unregister))
					updateTargetGeometry(Data)
					evaluate()
					
					return unregister
				end
			end,
			destroy = function()
				-- upvalues: Flag (ref), HeartbeatConnection (ref), Tbl (copy), List (copy), T (copy), v1 (ref), SignalsExperimentalModule (upval), disconnectAll (upval)
				if Flag then return end
				Flag = true
				
				if HeartbeatConnection ~= nil then
					HeartbeatConnection:Disconnect()
					HeartbeatConnection = nil
				end
				table.clear(Tbl)
				disconnectAll(List)
				local List1 = nil
				
				for i, Value in T do
					T[i] = nil
					local Connections = Value.connections
					disconnectAll(Connections)
					if Value.active then
						Value.active = false
						List1 = List1 or {}
						table.insert(List1, Value)
					end
				end
				v1 = nil
				
				if List1 ~= nil then
					local v4 = nil
					SignalsExperimentalModule.batch(function()
						-- upvalues: List1 (copy), v4 (copy)
						if List1 ~= nil then
							for _, Value in List1 do
								Value.setActive(false)
							end
						end
						if v4 ~= nil then
							for _, Value1 in v4 do
								Value1.setActive(true)
							end
						end
					end)
				end
			end
		}
	end
}