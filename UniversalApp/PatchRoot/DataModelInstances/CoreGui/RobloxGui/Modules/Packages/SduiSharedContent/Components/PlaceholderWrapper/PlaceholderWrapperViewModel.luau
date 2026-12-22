local Parent = script:FindFirstAncestor("Components").Parent.Parent
local OtterModule = require(Parent.Otter)
local DeclaresFocusModule = require(Parent.PageRuntime.declaresFocus)
local GetEstimatedListHeightModule = require(Parent.SduiRenderer.getEstimatedListHeight)
local SignalsModule = require(Parent.Signals)
local Sine = Enum.EasingStyle.Sine
local config = {
	isPlaceholder = true,
	real = true,
	placeholder = true,
	transitionDurationSeconds = true,
	mountRealDuringPlaceholder = true,
	layoutOrder = true,
	zIndex = true,
	componentConfig = true,
	sduiContext = true,
	debugName = true,
	analyticsContext = true
}

return function(p1)
	-- upvalues: SignalsModule (copy), OtterModule (copy), Sine (copy), DeclaresFocusModule (copy), GetEstimatedListHeightModule (copy), config (copy)
	local Computed = SignalsModule.createComputed(function(p2): boolean
		-- upvalues: p1 (copy)
		return p1.inputs(p2).isPlaceholder == true
	end)
	
	local function _(p2): boolean
		-- upvalues: p1 (copy)
		return p1.inputs(p2).mountRealDuringPlaceholder == true
	end
	
	local Signal, Signal2 = SignalsModule.createSignal(Computed(false))
	local Signal1, Signal2_1 = SignalsModule.createSignal(0)
	local v1 = nil
	local Inverted = not Computed(false)
	
	local _ = function()
		-- upvalues: v1 (ref)
		if v1 then
			v1:destroy()
			v1 = nil
		end
	end
	
	local function mountPlaceholderLayer()
		-- upvalues: v1 (ref), Signal2_1 (copy), Inverted (ref), OtterModule (upval), Signal2 (copy)
		if v1 then
			v1:destroy()
			v1 = nil
		end
		Signal2_1(0)
		Inverted = false
		local SingleMotor = OtterModule.createSingleMotor(0)
		SingleMotor:onStep(function(p2)
			-- upvalues: Signal2_1 (upval)
			Signal2_1(p2)
		end)
		SingleMotor:onComplete(function(p2: number)
			-- upvalues: v1 (upval), Signal2 (upval)
			if p2 >= 1 then
				if v1 then
					v1:destroy()
					v1 = nil
				end
				Signal2(false)
			end
		end)
		v1 = SingleMotor
	end
	
	if Signal(false) then
		mountPlaceholderLayer()
	end
	local Flag = false
	p1.scope.onDispose(function()
		-- upvalues: Flag (ref), v1 (ref)
		Flag = true
		
		if v1 then
			v1:destroy()
			v1 = nil
		end
	end)
	
	local function onRealCommitted()
		-- upvalues: Flag (ref), Signal (copy), Computed (copy), Signal2 (copy), mountPlaceholderLayer (copy)
		if not Flag and not Signal(false) and Computed(false) then
			Signal2(true)
			mountPlaceholderLayer()
			
			return
		end
	end
	
	p1.whileAttached(function(p2)
		-- upvalues: v1 (ref), Computed (copy), Inverted (ref), Signal2 (copy), mountPlaceholderLayer (copy), Signal (copy), p1 (copy), OtterModule (upval), Sine (upval)
		p2.onDispose(function()
			-- upvalues: v1 (upval)
			if v1 then
				v1:stop()
			end
		end)
		
		if v1 ~= nil then
			if Computed(false) or not Inverted then
				if Computed(false) and not Inverted then
					mountPlaceholderLayer()
				end
			else
				if v1 then
					v1:destroy()
					v1 = nil
				end
				Signal2(false)
			end
		end
		p2.effectOnChange(function(p3)
			-- upvalues: Computed (upval), Signal (upval), p1 (upval)
			return Computed(p3), Signal(p3), p1.inputs(p3).transitionDurationSeconds or 0.15
		end, function(p3, p4, Duration)
			-- upvalues: v1 (upval), Inverted (upval), OtterModule (upval), Sine (upval)
			local v2 = v1
			
			if not p4 or v2 == nil then
				return nil
			end
			local NoP7 = not p3
			
			if Inverted == NoP7 then
				return nil
			else
				Inverted = NoP7
				v2:setGoal((OtterModule.ease(if NoP7 then 1 else 0, { duration = Duration, easingStyle = Sine })))
				
				return nil
			end
		end)
	end)
	local Computed1 = SignalsModule.createComputed(function(p2): boolean
		-- upvalues: Signal (copy), Computed (copy), p1 (copy)
		return not Signal(p2) or (not Computed(p2) or p1.inputs(p2).mountRealDuringPlaceholder == true)
	end)
	p1.defaultFocus({
		from = function(p2)
			-- upvalues: p1 (copy), Computed1 (copy), Signal (copy)
			local InputsResult = p1.inputs(p2)
			local List = {}
			
			if InputsResult.real ~= nil and Computed1(p2) then
				table.insert(List, { viewModel = InputsResult.real })
			end
			if InputsResult.placeholder ~= nil and Signal(p2) then
				table.insert(List, { viewModel = InputsResult.placeholder })
			end
			return List
		end,
		eligible = DeclaresFocusModule
	})
	
	return {
		estimatedListHeight = function(p2)
			-- upvalues: p1 (copy), GetEstimatedListHeightModule (upval), Signal (copy), Computed (copy)
			local InputsResult = p1.inputs(p2)
			local Largest: number? = nil
			local Flag = false
			
			local function _(p3)
				-- upvalues: GetEstimatedListHeightModule (upval), p2 (copy), Flag (ref), Largest (ref)
				if p3 == nil then return end
				local EstimatedListHeightModule: number = GetEstimatedListHeightModule(p3, p2)
				
				if EstimatedListHeightModule == nil then
					Flag = true
					
					return
				else
					Largest = math.max(Largest or 0, EstimatedListHeightModule)
				end
			end
			
			if Signal(p2) then
				local Placeholder = InputsResult.placeholder
				
				if Placeholder ~= nil then
					local EstimatedListHeightModule: number = GetEstimatedListHeightModule(Placeholder, p2)
					
					if EstimatedListHeightModule == nil then
						Flag = true
					else
						Largest = math.max(Largest or 0, EstimatedListHeightModule)
					end
				end
			end
			if not Signal(p2) or not Computed(p2) or p1.inputs(p2).mountRealDuringPlaceholder == true then
				local Real = InputsResult.real
				
				if Real ~= nil then
					local EstimatedListHeightModule: number = GetEstimatedListHeightModule(Real, p2)
					
					if EstimatedListHeightModule == nil then
						Flag = true
					else
						Largest = math.max(Largest or 0, EstimatedListHeightModule)
					end
				end
			end
			return if Flag then nil else Largest
		end,
		real = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).real
		end,
		placeholder = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).placeholder
		end,
		isPlaceholder = Computed,
		onRealCommitted = onRealCommitted,
		forwardedProps = SignalsModule.createComputed(function(p2)
			-- upvalues: p1 (copy), config (upval)
			local v2 = nil
			
			for i, value in p1.inputs(p2) do
				if not config[i] then
					if v2 == nil then
						v2 = {}
					end
					v2[i] = value
				end
			end
			return v2
		end),
		shouldShowReal = Computed1,
		isPlaceholderMounted = Signal,
		transparency = SignalsModule.createComputed(function()
			-- upvalues: Signal1 (copy)
			return Signal1
		end),
		layoutOrder = function(p3)
			-- upvalues: p1 (copy)
			return p1.inputs(p3).layoutOrder
		end,
		zIndex = function(p3)
			-- upvalues: p1 (copy)
			return p1.inputs(p3).zIndex
		end
	}
end