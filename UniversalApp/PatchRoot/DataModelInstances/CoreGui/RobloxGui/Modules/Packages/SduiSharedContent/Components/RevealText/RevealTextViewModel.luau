local Parent = script:FindFirstAncestor("Components").Parent.Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent.Signals)
local BuildRevealTextFramesModule = require(script.Parent.buildRevealTextFrames)

local function _(p1): number
	local RevealInterval: number = p1.revealInterval
	
	return if RevealInterval == nil then 0.05 else math.max(RevealInterval, 0)
end

return function(p1)
	-- upvalues: SignalsModule (copy), BuildRevealTextFramesModule (copy), GetRuntimeHostFunction (copy)
	local Text = nil
	local Delimiter = nil
	local RichText = nil
	local v1 = nil
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: p1 (copy), v1 (ref), Text (ref), Delimiter (ref), RichText (ref), BuildRevealTextFramesModule (upval)
		local InputsResult = p1.inputs(p2)
		
		if v1 == nil or Text ~= InputsResult.text or Delimiter ~= InputsResult.delimiter or RichText ~= InputsResult.richText then
			local RevealTextFramesModule = BuildRevealTextFramesModule(InputsResult.text, InputsResult.delimiter, InputsResult.richText)
			Text = InputsResult.text
			Delimiter = InputsResult.delimiter
			RichText = InputsResult.richText
			v1 = RevealTextFramesModule
			
			return RevealTextFramesModule
		else
			return v1
		end
	end)
	local ComputedResult = Computed(false)
	local RevealInterval: number = p1.peekInputs().revealInterval
	local Largest: number = if RevealInterval == nil then 0.05 else math.max(RevealInterval, 0)
	local Signal, Signal2 = SignalsModule.createSignal(if Largest == 0 then #ComputedResult else 1)
	p1.whileAttached(function(p2)
		-- upvalues: p1 (copy), Computed (copy), Signal2 (copy), GetRuntimeHostFunction (upval)
		p2.effectOnChange(function(p3)
			-- upvalues: p1 (upval)
			local InputsResult = p1.inputs(p3)
			local Text = InputsResult.text
			local Delimiter = InputsResult.delimiter
			local RichText = InputsResult.richText
			local RevealInterval: number = InputsResult.revealInterval
			
			if RevealInterval == nil then
				return Text, Delimiter, RichText, 0.05
			else
				return Text, Delimiter, RichText, (math.max(RevealInterval, 0))
			end
		end, function(_, _, _, p3)
			-- upvalues: Computed (upval), Signal2 (upval), GetRuntimeHostFunction (upval)
			local ComputedResult = Computed(false)
			
			if p3 == 0 then
				Signal2(#ComputedResult)
				
				return function() end
			end
			Signal2(1)
			local RuntimeHost = GetRuntimeHostFunction()
			local DelayResult = nil
			
			local function step(p4)
				-- upvalues: ComputedResult (copy), DelayResult (ref), RuntimeHost (copy), p3 (copy), Signal2 (upval), step (copy)
				if #ComputedResult < p4 then
					DelayResult = nil
					
					return
				else
					DelayResult = RuntimeHost.clock.delay(p3, function()
						-- upvalues: Signal2 (upval), p4 (copy), step (upval)
						Signal2(p4)
						step(p4 + 1)
					end)
				end
			end
			
			if #ComputedResult < 2 then
				DelayResult = nil
			else
				local v2 = 2
				DelayResult = RuntimeHost.clock.delay(p3, function()
					-- upvalues: Signal2 (upval), v2 (copy), step (copy)
					Signal2(v2)
					step(v2 + 1)
				end)
			end
			return function()
				-- upvalues: DelayResult (ref)
				if DelayResult ~= nil then
					DelayResult()
				end
			end
		end)
	end)
	
	return {
		inputs = p1.inputs,
		text = function(p2)
			-- upvalues: Computed (copy), Signal (copy)
			local ComputedResult = Computed(p2)
			
			return ComputedResult[math.min(Signal(p2), #ComputedResult)]
		end,
		fullText = function(p2)
			-- upvalues: Computed (copy)
			local ComputedResult = Computed(p2)
			
			return ComputedResult[#ComputedResult]
		end
	}
end