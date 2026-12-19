local Parent = script:FindFirstAncestor("LayoutCoreDev").Parent.Parent
local CreateMeasureBeforeShowModule = require(Parent.LayoutCore.MeasureBeforeShow.createMeasureBeforeShow)
local SignalsModule = require(Parent.Signals)
local LayoutSamplerModule = require(script.Parent.layoutSampler)

local function _(Vector): Rect
	return Rect.new(Vector.x, Vector.y, Vector.x + Vector.width, Vector.y + Vector.height)
end

local function inMotion(List, Text: string): boolean
	for _, value in List do
		if Text == value or string.sub(Text, 1, #value + 1) == `{value}/` then
			return true
		end
	end
	return false
end

local function addChanges(List, Key, Width, State, FrameName, p1, p2)
	-- upvalues: inMotion (copy)
	for _, value in Key do
		local InMotionResult = inMotion(p2, value.path)
		local Text = nil
		
		if not InMotionResult then
			Text = `{FrameName}|{value.path}`
			InMotionResult = p1[Text]
		end
		if not InMotionResult then
			p1[Text] = true
			local From = value.from
			local _Rect = Rect.new(From.x, From.y, From.x + From.width, From.y + From.height)
			local To = value.to
			table.insert(List, {
				kind = "moved",
				width = Width,
				state = State,
				frame = FrameName,
				path = value.path,
				rect = _Rect,
				settledRect = Rect.new(To.x, To.y, To.x + To.width, To.y + To.height)
			})
		end
	end
end

local function motionRegions(Settled, List)
	local List1 = {}
	
	for _, value in Settled.byPath do
		if List ~= nil and value.testId ~= nil and table.find(List, value.testId) ~= nil then
			table.insert(List1, value.path)
		end
	end
	return List1
end

local function compareToSettled(List, RunLayoutFramesResult, Width, State, Motion)
	-- upvalues: motionRegions (copy), addChanges (copy), LayoutSamplerModule (copy), inMotion (copy)
	local MotionRegionsResult = motionRegions(RunLayoutFramesResult.settled, Motion)
	
	for i, frame in RunLayoutFramesResult.frames do
		if frame ~= RunLayoutFramesResult.settled then
			local t = {}
			local FrameName: string = `frame {i}`
			addChanges(List, LayoutSamplerModule.diffLayout(frame, RunLayoutFramesResult.settled, "instance"), Width, State, FrameName, t, MotionRegionsResult)
			addChanges(List, LayoutSamplerModule.diffLayout(frame, RunLayoutFramesResult.settled, "key"), Width, State, FrameName, t, MotionRegionsResult)
		end
	end
	for _, Frame in RunLayoutFramesResult.unstable do
		table.insert(List, {
			kind = "unstable",
			width = Width,
			state = State,
			frame = Frame,
			path = Frame
		})
	end
	for _, Path in RunLayoutFramesResult.oscillating do
		if not inMotion(MotionRegionsResult, (string.gsub(Path, " Absolute%a+$", ""))) then
			table.insert(List, {
				frame = "settled",
				kind = "oscillates",
				width = Width,
				state = State,
				path = Path
			})
		end
	end
	if not RunLayoutFramesResult.isSettledInFrames then
		table.insert(List, {
			kind = "unsettled",
			path = "",
			width = Width,
			state = State,
			frame = `frame {RunLayoutFramesResult.frameCount}`
		})
	end
end

local _ = function(Text: string, p3): boolean
	return p3 == "AiOverview" and string.match(Text, "^aiOverviewReservedHeight: %S") ~= nil
end

return function(Callback, p3)
	-- upvalues: CreateMeasureBeforeShowModule (copy), SignalsModule (copy), LayoutSamplerModule (copy), compareToSettled (copy), addChanges (copy), motionRegions (copy)
	local List = {}
	
	for _, width in p3.widths do
		local CallbackResult = Callback(width)
		local List1 = {}
		local MeasureBeforeShowModule = CreateMeasureBeforeShowModule({
			name = `findLayoutShift {width}`,
			report = function(p4)
				-- upvalues: List1 (copy)
				table.insert(List1, p4)
			end
		})
		
		local function Effect() end
		
		if p3.isGated ~= false then
			CallbackResult.Visible = false
			Effect = SignalsModule.createEffect(function(p4)
				-- upvalues: CallbackResult (copy), MeasureBeforeShowModule (copy)
				CallbackResult.Visible = MeasureBeforeShowModule.isShown(p4)
			end)
			MeasureBeforeShowModule.attach(CallbackResult)
		end
		local RunLayoutFramesResult = LayoutSamplerModule.runLayoutFrames(CallbackResult)
		MeasureBeforeShowModule.dispose()
		Effect()
		
		for _, Path in List1 do
			table.insert(List, {
				state = "mounted",
				frame = "step",
				kind = "unsettled",
				width = width,
				path = Path
			})
		end
		compareToSettled(List, RunLayoutFramesResult, width, "mounted", p3.motion)
		local Settled = RunLayoutFramesResult.settled
		local States = p3.states or {}
		for _, state in States do
			local NoCause: boolean = state.cause == nil or string.match(state.cause, "^userAction: %S") ~= nil
			
			if not NoCause then
				local Cause: string = state.cause
				NoCause = p3.component == "AiOverview" and string.match(Cause, "^aiOverviewReservedHeight: %S") ~= nil
			end
			if not NoCause then
				error(`findLayoutShift: state "{state.name}" cause must be "userAction: <reason>" or "aiOverviewReservedHeight: <reason>" (only with component = "AiOverview"), got "{state.cause}"`)
			end
			local RunLayoutFramesResult1 = LayoutSamplerModule.runLayoutFrames(CallbackResult, {
				step = function()
					-- upvalues: p3 (copy), state (copy)
					if p3.act == nil then
						state.apply()
						
						return
					else
						p3.act(state.apply)
					end
				end
			})
			compareToSettled(List, RunLayoutFramesResult1, width, state.name, p3.motion)
			
			if state.cause == nil then
				local t = {}
				local config = { isGrowingDown = true }
				addChanges(List, LayoutSamplerModule.diffLayout(Settled, RunLayoutFramesResult1.settled, "instance", config), width, state.name, "settled", t, (motionRegions(RunLayoutFramesResult1.settled, p3.motion)))
				addChanges(List, LayoutSamplerModule.diffLayout(Settled, RunLayoutFramesResult1.settled, "key", config), width, state.name, "settled", t, (motionRegions(RunLayoutFramesResult1.settled, p3.motion)))
			end
			Settled = RunLayoutFramesResult1.settled
		end
	end
	return List
end