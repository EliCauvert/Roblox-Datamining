local Parent = script:FindFirstAncestor("PageRuntimeDev").Parent.Parent
local SignalsModule = require(Parent.Signals)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local PageFrameMockModule = require(script.Parent.pageFrameMock)

local function _()
	return {
		rowRenders = 0,
		inputSets = 0,
		inputChanges = 0,
		computedRuns = 0,
		effectRuns = 0,
		scans = 0,
		scanTagged = 0,
		mounts = 0,
		instancesAdded = 0
	}
end

return function(Callback)
	-- upvalues: SignalsModule (copy), TypedTutilsModule (copy), PageFrameMockModule (copy)
	local config = {
		rowRenders = 0,
		inputSets = 0,
		inputChanges = 0,
		computedRuns = 0,
		effectRuns = 0,
		scans = 0,
		scanTagged = 0,
		mounts = 0,
		instancesAdded = 0
	}
	local Tbl = {}
	local t = {}
	local Count = 0
	local List = {}
	
	local function _(p1)
		-- upvalues: Tbl (copy)
		local DebugInfo, DebugInfo2 = debug.info(p1, "sl")
		local Text: string = `{DebugInfo}:{DebugInfo2}`
		Tbl[Text] = (Tbl[Text] or 0) + 1
	end
	
	local _ = function(p1, Key, Callback)
		-- upvalues: List (copy)
		local v1 = p1[Key]
		p1[Key] = Callback(v1)
		table.insert(List, function()
			-- upvalues: p1 (copy), Key (copy), v1 (copy)
			p1[Key] = v1
		end)
	end
	
	return {
		install = function()
			-- upvalues: SignalsModule (upval), TypedTutilsModule (upval), config (copy), Tbl (copy), List (copy), PageFrameMockModule (upval)
			local function _(Callback)
				-- upvalues: TypedTutilsModule (upval), config (upval), Tbl (upval)
				return function(p1, ShallowEqual, ...)
					-- upvalues: Callback (copy), TypedTutilsModule (upval), config (upval), Tbl (upval)
					local CallbackResult, CallbackResult2 = Callback(p1, ShallowEqual, ...)
					
					if ShallowEqual == TypedTutilsModule.shallowEqual then
						local v1 = p1
						
						return CallbackResult, function(p2, ...)
							-- upvalues: config (upval), Tbl (upval), TypedTutilsModule (upval), v1 (ref), CallbackResult2 (copy)
							config.inputSets += 1
							local DebugInfo, DebugInfo2 = debug.info(2, "sl")
							local Text: string = `set@{DebugInfo}:{DebugInfo2}`
							Tbl[Text] = (Tbl[Text] or 0) + 1
							
							if not TypedTutilsModule.shallowEqual(v1, p2) then
								config.inputChanges += 1
							end
							v1 = p2
							
							return CallbackResult2(p2, ...)
						end
					else
						return CallbackResult, CallbackResult2
					end
				end
			end
			
			local CreateSignal = SignalsModule.createSignal
			
			function SignalsModule.createSignal(p1, ShallowEqual, ...)
				-- upvalues: CreateSignal (copy), TypedTutilsModule (upval), config (upval), Tbl (upval)
				local CallbackResult, CallbackResult2 = CreateSignal(p1, ShallowEqual, ...)
				
				if ShallowEqual == TypedTutilsModule.shallowEqual then
					local v1 = p1
					
					return CallbackResult, function(p2, ...)
						-- upvalues: config (upval), Tbl (upval), TypedTutilsModule (upval), v1 (ref), CallbackResult2 (copy)
						config.inputSets += 1
						local DebugInfo, DebugInfo2 = debug.info(2, "sl")
						local Text: string = `set@{DebugInfo}:{DebugInfo2}`
						Tbl[Text] = (Tbl[Text] or 0) + 1
						
						if not TypedTutilsModule.shallowEqual(v1, p2) then
							config.inputChanges += 1
						end
						v1 = p2
						
						return CallbackResult2(p2, ...)
					end
				else
					return CallbackResult, CallbackResult2
				end
			end
			
			local v1 = "createSignal"
			table.insert(List, function()
				-- upvalues: SignalsModule (copy), v1 (copy), CreateSignal (copy)
				SignalsModule[v1] = CreateSignal
			end)
			
			local _ = function(Callback)
				-- upvalues: config (upval), Tbl (upval)
				return function(Callback1, ...)
					-- upvalues: Callback (copy), config (upval), Tbl (upval)
					return Callback(function(...)
						-- upvalues: config (upval), Callback1 (copy), Tbl (upval)
						config.computedRuns += 1
						local DebugInfo, DebugInfo2 = debug.info(Callback1, "sl")
						local Text: string = `{DebugInfo}:{DebugInfo2}`
						Tbl[Text] = (Tbl[Text] or 0) + 1
						
						return Callback1(...)
					end, ...)
				end
			end
			
			local CreateComputed = SignalsModule.createComputed
			
			function SignalsModule.createComputed(Callback1, ...)
				-- upvalues: CreateComputed (copy), config (upval), Tbl (upval)
				return CreateComputed(function(...)
					-- upvalues: config (upval), Callback1 (copy), Tbl (upval)
					config.computedRuns += 1
					local DebugInfo, DebugInfo2 = debug.info(Callback1, "sl")
					local Text: string = `{DebugInfo}:{DebugInfo2}`
					Tbl[Text] = (Tbl[Text] or 0) + 1
					
					return Callback1(...)
				end, ...)
			end
			
			local v2 = "createComputed"
			table.insert(List, function()
				-- upvalues: SignalsModule (copy), v2 (copy), CreateComputed (copy)
				SignalsModule[v2] = CreateComputed
			end)
			
			local _ = function(Callback)
				-- upvalues: config (upval), Tbl (upval)
				return function(Callback1, ...)
					-- upvalues: Callback (copy), config (upval), Tbl (upval)
					return Callback(function(...)
						-- upvalues: config (upval), Callback1 (copy), Tbl (upval)
						config.effectRuns += 1
						local DebugInfo, DebugInfo2 = debug.info(Callback1, "sl")
						local Text: string = `{DebugInfo}:{DebugInfo2}`
						Tbl[Text] = (Tbl[Text] or 0) + 1
						
						return Callback1(...)
					end, ...)
				end
			end
			
			local CreateEffect = SignalsModule.createEffect
			
			function SignalsModule.createEffect(Callback1, ...)
				-- upvalues: CreateEffect (copy), config (upval), Tbl (upval)
				return CreateEffect(function(...)
					-- upvalues: config (upval), Callback1 (copy), Tbl (upval)
					config.effectRuns += 1
					local DebugInfo, DebugInfo2 = debug.info(Callback1, "sl")
					local Text: string = `{DebugInfo}:{DebugInfo2}`
					Tbl[Text] = (Tbl[Text] or 0) + 1
					
					return Callback1(...)
				end, ...)
			end
			
			local v3 = "createEffect"
			table.insert(List, function()
				-- upvalues: SignalsModule (copy), v3 (copy), CreateEffect (copy)
				SignalsModule[v3] = CreateEffect
			end)
			PageFrameMockModule.countRowsInto(function()
				-- upvalues: config (upval)
				config.rowRenders += 1
			end)
			table.insert(List, function()
				-- upvalues: PageFrameMockModule (upval)
				PageFrameMockModule.countRowsInto(nil)
			end)
		end,
		uninstall = function()
			-- upvalues: List (copy)
			for i = #List, 1, -1 do
				List[i]()
			end
			table.clear(List)
		end,
		watchMounts = function(p1)
			-- upvalues: config (copy), t (copy), Count (ref)
			local MountFunction = p1.mount
			
			function p1.mount(Key)
				-- upvalues: config (upval), t (upval), Count (upval), MountFunction (copy)
				config.mounts += 1
				
				if not t[Key] then
					t[Key] = true
					Count += 1
				end
				return MountFunction(Key)
			end
		end,
		visited = function()
			-- upvalues: Count (ref)
			return Count
		end,
		snapshot = function()
			-- upvalues: config (copy)
			return table.clone(config)
		end,
		since = function(p1)
			-- upvalues: config (copy)
			local t = {}
			
			for i, value in config do
				t[i] = value - p1[i]
			end
			return t
		end,
		sourceSnapshot = function()
			-- upvalues: Tbl (copy)
			return table.clone(Tbl)
		end,
		topSources = function(p2, p3)
			-- upvalues: Tbl (copy)
			local List = {}
			
			for Source, value in Tbl do
				local Runs = value - (p3 and p3[Source] or 0)
				
				if Runs > 0 then
					table.insert(List, { source = Source, runs = Runs })
				end
			end
			table.sort(List, function(A, B): boolean
				return B.runs < A.runs or A.runs == B.runs and A.source < B.source
			end)
			while p2 < #List do
				table.remove(List)
			end
			return List
		end,
		watchInstances = function(p4)
			-- upvalues: config (copy), List (copy)
			local DescendantAddedConnection = p4.DescendantAdded:Connect(function()
				-- upvalues: config (upval)
				config.instancesAdded += 1
			end)
			table.insert(List, function()
				-- upvalues: DescendantAddedConnection (copy)
				DescendantAddedConnection:Disconnect()
			end)
		end,
		scrollTo = function(ScrollFrame, CanvasPosition)
			-- upvalues: Callback (copy)
			Callback(function()
				-- upvalues: ScrollFrame (copy), CanvasPosition (copy)
				ScrollFrame.CanvasPosition = CanvasPosition
			end)
			
			for _ = 1, 4 do
				Callback(function()
					task.wait()
				end)
			end
		end,
		horizontalScrollers = function(Object)
			local List = {}
			
			for _, ScrollingFrame in Object:GetDescendants() do
				if ScrollingFrame:IsA("ScrollingFrame") and ScrollingFrame.ScrollingDirection == Enum.ScrollingDirection.X then
					table.insert(List, ScrollingFrame)
				end
			end
			return List
		end
	}
end