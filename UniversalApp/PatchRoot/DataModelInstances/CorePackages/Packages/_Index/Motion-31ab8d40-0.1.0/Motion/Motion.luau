-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local _ = require(script.Parent.Types)
local Presets = require(script.Parent.Utility.TimingConfigs).presets
local Preset = Presets[require(script.Parent.Enums.TransitionPreset).Default]

local function getTransition(p1) --[[ Line: 12 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Preset (copy)
	return p1.transition or { default = Preset }
end

return {
	createState = function(List, p1)
		-- upvalues: Preset (copy), getTransition (copy)
		local Data = { transition = { default = p1 and p1.default or Preset } }
		
		for i, Value in List do
			Data[i] = Value
			
			if p1 and p1[i] then
				getTransition(Data)[i] = p1[i]
			end
		end
		return Data
	end,
	transition = function(p2, p3)
		-- upvalues: Presets (copy), Preset (copy)
		local Preset1 = if type(p2) == "string" then Presets[p2] or Preset else p2
		local Data = {
			duration = Preset1 and Preset1.duration or Preset.duration,
			easingStyle = Preset1 and Preset1.easingStyle or Preset.easingStyle,
			delay = Preset1 and Preset1.delay or Preset.delay
		}
		
		if p3 then
			if p3.duration then
				Data.duration = p3.duration
			end
			if p3.easingStyle then
				Data.easingStyle = p3.easingStyle
			end
			if p3.delay then
				Data.delay = p3.delay
			end
		end
		return Data
	end,
	animate = function(p2, List)
		-- upvalues: Preset (copy)
		if not p2 then return end
		local Transition = p2.transition or { default = Preset }
		
		for i, Value in List do
			local TransitionEntry = Transition[i]
			local Default = if TransitionEntry == nil then Transition.default else TransitionEntry
			
			if Default.delay and Default.delay > 0 then
				local Copy = table.clone(Default)
				task.delay(Default.delay, function()
					-- upvalues: Value (copy), p2 (copy), i (copy), Copy (copy)
					Value(p2[i], Copy)
				end)
			else
				Value(p2[i], Default)
			end
		end
	end
}