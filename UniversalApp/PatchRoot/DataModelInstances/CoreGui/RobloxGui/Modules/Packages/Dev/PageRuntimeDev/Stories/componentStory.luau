local StoryControlsModule = require(script.Parent.storyControls)

return function(p1)
	-- upvalues: StoryControlsModule (copy)
	local StoryControlsModuleResult = StoryControlsModule(p1.sample, p1.variants)
	local v1 = nil
	local List = {}
	
	local function onCleanup(p2)
		-- upvalues: List (ref)
		table.insert(List, p2)
	end
	
	local function _()
		-- upvalues: v1 (ref), p1 (copy), onCleanup (copy)
		if v1 == nil then
			local SlotsFunction = p1.slots
			local T = if SlotsFunction == nil then {} else SlotsFunction(onCleanup)
			v1 = T
			
			return T
		else
			return v1
		end
	end
	
	return {
		name = p1.name,
		summary = p1.summary,
		controls = StoryControlsModuleResult.controls,
		apply = function(p2)
			-- upvalues: StoryControlsModuleResult (copy), v1 (ref), p1 (copy), onCleanup (copy)
			local ApplyResult = StoryControlsModuleResult.apply(p2)
			local config = { viewModel = ApplyResult.viewModel }
			local Slots = nil
			
			if v1 == nil then
				local SlotsFunction = p1.slots
				local T = if SlotsFunction == nil then {} else SlotsFunction(onCleanup)
				v1 = T
				Slots = T
			else
				Slots = v1
			end
			config.slots = Slots
			config.containerWidth = ApplyResult.containerWidth
			config.variant = ApplyResult.variant
			
			return config
		end,
		dispose = function()
			-- upvalues: List (ref), v1 (ref)
			local List1 = List
			List = {}
			v1 = nil
			
			for _, value in List1 do
				value()
			end
		end
	}
end