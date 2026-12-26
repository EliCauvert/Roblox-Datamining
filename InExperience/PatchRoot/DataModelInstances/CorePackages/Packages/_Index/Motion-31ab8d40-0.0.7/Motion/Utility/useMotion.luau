-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.Parent.React)
local UseAnimatedValueModule = require(Parent.useAnimatedValue)
local _ = require(Parent1.Types)
local TimingConfigsModule = require(Parent.TimingConfigs)
local TransitionPresetModule = require(Parent1.Enums.TransitionPreset)

return function(List)
	-- upvalues: ReactModule (copy), UseAnimatedValueModule (copy), TransitionPresetModule (copy), TimingConfigsModule (copy)
	local T = {}
	local T1 = {}
	local UseRefResult = ReactModule.useRef({})
	
	for i, Value in List do
		if type(Value) ~= "table" or i ~= "transition" then
			local UseAnimatedValueModuleResult2
			T[i], UseAnimatedValueModuleResult2 = UseAnimatedValueModule(Value)
			T1[i] = UseAnimatedValueModuleResult2
		end
	end
	return T, function(p1, p2)
		-- upvalues: T1 (copy), UseRefResult (copy), TransitionPresetModule (upval), TimingConfigsModule (upval)
		if not p1 then return end
		local Count = 0
		local T = {}
		
		for i in T1 do
			if i ~= "transition" and p1[i] ~= nil then
				Count += 1
			end
		end
		local Count1 = 0
		
		local function propertyOnComplete(Key) --[[ Line: 57 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: T (copy), p1 (copy), Count1 (ref), p2 (copy), Count (ref)
			T[Key] = p1[Key]
			Count1 += 1
			
			if p2 and p2.onAnimationComplete then
				p2.onAnimationComplete(Key)
			end
			if Count1 == Count and p2 and p2.onAnimationComplete then
				p2.onAnimationComplete(true)
			end
		end
		
		for i1, Value in T1 do
			if i1 ~= "transition" and p1[i1] ~= nil then
				if UseRefResult.current[i1] then
					local CurrentEntry = UseRefResult.current[i1]
					
					if CurrentEntry then
						task.cancel(CurrentEntry)
					end
					UseRefResult.current[i1] = nil
				end
				local Transition = p1.transition or {
					[TransitionPresetModule.Default] = TimingConfigsModule.getDefaultTransition()
				}
				local Copy = table.clone(Transition[i1] or (Transition[TransitionPresetModule.Default] or TimingConfigsModule.getDefaultTransition()))
				
				function Copy.onComplete()
					-- upvalues: i1 (copy), T (copy), p1 (copy), Count1 (ref), p2 (copy), Count (ref), propertyOnComplete (copy)
					propertyOnComplete(i1)
				end
				
				local Delay = Copy.delay or 0
				
				if Delay > 0 then
					UseRefResult.current[i1] = task.delay(Delay, function()
						-- upvalues: UseRefResult (upval), i1 (copy), Value (copy), p1 (copy), Copy (copy)
						UseRefResult.current[i1] = nil
						Value(p1[i1], Copy)
					end)
				else
					Value(p1[i1], Copy)
				end
			end
		end
	end
end