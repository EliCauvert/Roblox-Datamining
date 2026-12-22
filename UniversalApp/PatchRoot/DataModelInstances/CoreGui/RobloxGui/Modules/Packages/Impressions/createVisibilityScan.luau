local Parent = script:FindFirstAncestor("Impressions").Parent
local AssertFunction = require(Parent.ArgCheck.argCheck).assert
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local ObservePulseModule = require(Parent.Pulse.observePulse)
local SignalsModule = require(Parent.Signals)
local MaxFramesModule = require(Parent.LayoutCore.MeasureBeforeShow.maxFrames)
local DetectorGeometryModule = require(script.Parent.detectorGeometry)

local function _(p1): boolean
	return p1.min.X < p1.max.X and p1.min.Y < p1.max.Y
end

return function(p1)
	-- upvalues: GetRuntimeHostFunction (copy), DetectorGeometryModule (copy), AssertFunction (copy), MaxFramesModule (copy), SignalsModule (copy), ObservePulseModule (copy)
	local Clock = p1.clock or GetRuntimeHostFunction().clock
	local Timing = p1.timing
	local ViewFillPercent = p1.viewFillPercent or 0.25
	local List = {}
	local Count = 0
	local Flag = false
	local v1 = nil
	local t = {}
	local Flag1 = true
	local NowResult = nil
	local v2 = nil
	local DelayResult = nil
	
	local function _(ViewPortBounds)
		-- upvalues: ViewFillPercent (copy), p1 (copy)
		return {
			viewPortBounds = ViewPortBounds,
			viewFillPercent = ViewFillPercent,
			shouldSkipZeroSizes = p1.shouldSkipZeroSizes
		}
	end
	
	local _ = function(): boolean
		-- upvalues: p1 (copy)
		local GetIsActiveFunction = p1.getIsActive
		
		return GetIsActiveFunction ~= nil and GetIsActiveFunction(false) == false
	end
	
	local function scan()
		-- upvalues: Flag1 (ref), p1 (copy), NowResult (ref), Clock (copy), v1 (ref), ViewFillPercent (copy), Count (ref), List (copy), t (copy), DetectorGeometryModule (upval), Flag (ref)
		if Flag1 then
			local GetIsActiveFunction = p1.getIsActive
			
			if GetIsActiveFunction == nil or GetIsActiveFunction(false) ~= false then
				local Bounds = p1.getBounds(false)
				
				if Bounds.min.X < Bounds.max.X and Bounds.max.Y > Bounds.min.Y then
					NowResult = Clock.now()
				end
				local GetFillBoundsFunction = p1.getFillBounds
				local V12 = v1 or {
					viewPortBounds = Bounds,
					viewFillPercent = ViewFillPercent,
					shouldSkipZeroSizes = p1.shouldSkipZeroSizes
				}
				
				if Count > 0 then
					V12 = {
						viewPortBounds = Bounds,
						viewFillPercent = ViewFillPercent,
						shouldSkipZeroSizes = p1.shouldSkipZeroSizes
					}
				elseif v1 == nil then
					v1 = V12
				end
				V12.viewPortBounds = Bounds
				V12.viewPortFillBounds = if GetFillBoundsFunction then GetFillBoundsFunction(false) else nil
				Count += 1
				
				for i = 1, #List do
					local Entry = List[i]
					
					if Entry then
						local CollectResult = Entry.collect(Bounds)
						
						if CollectResult ~= nil then
							local Tbl = t
							
							if Count > 1 then
								Tbl = {}
							else
								table.clear(Tbl)
							end
							for _, value in CollectResult do
								if DetectorGeometryModule.isInstanceVisible(value, V12) then
									table.insert(Tbl, value)
								end
							end
							Entry.onScanned(Tbl, Bounds)
						end
					end
				end
				Count -= 1
				
				if Count == 0 and Flag then
					Flag = false
					
					for i1 = #List, 1, -1 do
						if not List[i1] then
							table.remove(List, i1)
						end
					end
				end
				return
			end
		end
	end
	
	local function request()
		-- upvalues: Flag1 (ref), p1 (copy), v2 (ref), NowResult (ref), Timing (copy), Clock (copy), DelayResult (ref), AssertFunction (upval), scan (copy)
		if Flag1 then
			local GetIsActiveFunction = p1.getIsActive
			
			if GetIsActiveFunction == nil or GetIsActiveFunction(false) ~= false then
				if p1.canScan ~= nil and not p1.canScan() then return end
				if v2 ~= nil then return end
				local v3 = 0
				
				if NowResult ~= nil then
					local NewNowResult = NowResult + Timing.intervalSec
					v2 = NewNowResult
					v3 = NewNowResult - Clock.now()
				end
				if v3 > 0 then
					DelayResult = Clock.delay(v3, function()
						-- upvalues: DelayResult (upval), AssertFunction (upval), v2 (upval), Clock (upval), scan (upval)
						DelayResult = nil
						AssertFunction(v2 ~= nil and v2 <= Clock.now())
						v2 = nil
						scan()
					end)
					
					return
				else
					v2 = nil
					scan()
					
					return
				end
			end
		end
	end
	
	local PreRenderConnection = nil
	local Count1 = 0
	local v3 = 0
	local v4 = 0
	
	local _ = function()
		-- upvalues: PreRenderConnection (ref)
		if PreRenderConnection then
			PreRenderConnection:Disconnect()
			PreRenderConnection = nil
		end
	end
	
	local function onLayoutStep()
		-- upvalues: Count1 (ref), v4 (ref), v3 (ref), MaxFramesModule (upval), PreRenderConnection (ref), request (copy)
		Count1 += 1
		local IsCountAbove = Count1 - v4 >= 2
		
		if not IsCountAbove and Count1 - v3 < MaxFramesModule then return end
		if IsCountAbove then
			if PreRenderConnection then
				PreRenderConnection:Disconnect()
				PreRenderConnection = nil
			end
		else
			v3 = Count1
		end
		request()
	end
	
	local Effect = nil
	
	local _ = function()
		-- upvalues: Effect (ref), SignalsModule (upval), p1 (copy), request (copy)
		Effect = SignalsModule.createEffect(function(p2)
			-- upvalues: p1 (upval), request (upval)
			p1.getBounds(p2)
			
			if p1.getFillBounds then
				p1.getFillBounds(p2)
			end
			if p1.getIsActive then
				p1.getIsActive(p2)
			end
			request()
		end)
	end
	
	local ObservePulseModuleResult = if p1.requests then ObservePulseModule(p1.requests, request) else nil
	
	return {
		register = function(Value)
			-- upvalues: List (copy), Effect (ref), SignalsModule (upval), p1 (copy), request (copy), Count (ref), Flag (ref)
			table.insert(List, Value)
			
			if Effect == nil then
				Effect = SignalsModule.createEffect(function(p2)
					-- upvalues: p1 (upval), request (upval)
					p1.getBounds(p2)
					
					if p1.getFillBounds then
						p1.getFillBounds(p2)
					end
					if p1.getIsActive then
						p1.getIsActive(p2)
					end
					request()
				end)
			else
				request()
			end
			return function()
				-- upvalues: List (upval), Value (copy), Count (upval), Flag (upval)
				local FoundIndex: number? = table.find(List, Value)
				
				if FoundIndex then
					if Count > 0 then
						List[FoundIndex] = false
						Flag = true
						
						return
					else
						table.remove(List, FoundIndex)
					end
				end
			end
		end,
		request = request,
		requestAfterLayout = function()
			-- upvalues: Flag1 (ref), PreRenderConnection (ref), v3 (ref), Count1 (ref), onLayoutStep (copy), v4 (ref)
			if not Flag1 then return end
			if PreRenderConnection == nil then
				v3 = Count1
				PreRenderConnection = game:GetService("RunService").PreRender:Connect(onLayoutStep)
			end
			v4 = Count1
		end,
		destroy = function()
			-- upvalues: Flag1 (ref), PreRenderConnection (ref), Effect (ref), ObservePulseModuleResult (copy), DelayResult (ref), List (copy), Flag (ref)
			Flag1 = false
			
			if PreRenderConnection then
				PreRenderConnection:Disconnect()
				PreRenderConnection = nil
			end
			if Effect then
				Effect()
			end
			if ObservePulseModuleResult then
				ObservePulseModuleResult()
			end
			if DelayResult then
				DelayResult()
				DelayResult = nil
			end
			table.clear(List)
			Flag = false
		end
	}
end