-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.6ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local ServicesModule = require(Foundation.Utility.Wrappers.Services)
local SliderStepDirectionModule = require(script.Parent.SliderStepDirection)
local CalculateAdjacentStepValueModule = require(script.Parent.calculateAdjacentStepValue)
local ConstantsModule = require(script.Parent.constants)

local function getStepSignForKeyCode(Value, p1) --[[ Line: 25 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ConstantsModule (copy)
	local Vertical: string = if p1 then "vertical" else "horizontal"
	
	return if table.find(ConstantsModule.stepIncrement[Vertical], Value) then 1 elseif table.find(ConstantsModule.stepDecrement[Vertical], Value) then -1 else nil
end

local function isExitKey(Value): boolean --[[ Line: 35 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ConstantsModule (copy)
	return table.find(ConstantsModule.exit, Value) ~= nil
end

local function getRepeatInterval(Count: number, Step: number): number --[[ Line: 39 | Recovered 1 call inlined by the compiler ]]
	return if Step == nil or not (Step > 0) then if Count >= 15 then 0.03 elseif Count >= 5 then 0.06 else 0.1 else 0.1
end

return function(p1, Step, Range, p2, Handlers)
	-- upvalues: ReactModule (copy), SliderStepDirectionModule (copy), CalculateAdjacentStepValueModule (copy), ConstantsModule (copy), ServicesModule (copy), getRepeatInterval (copy), getStepSignForKeyCode (copy), isExitKey (copy)
	local UseRefResult = ReactModule.useRef({ step = Step, range = Range, handlers = Handlers })
	UseRefResult.current = { step = Step, range = Range, handlers = Handlers }
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseRefResult (copy), SliderStepDirectionModule (upval), CalculateAdjacentStepValueModule (upval), ConstantsModule (upval), p2 (copy), ServicesModule (upval), getRepeatInterval (upval), getStepSignForKeyCode (upval), isExitKey (upval)
		if not p1 then return end
		local Input = nil
		local A = 0
		local SpawnedThread = nil
		local B = 0
		local C = 0
		
		local function performStep(p3: number) --[[ Line: 88 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: UseRefResult (upval), SliderStepDirectionModule (upval), CalculateAdjacentStepValueModule (upval)
			local Current = UseRefResult.current
			Current.handlers.onStep(CalculateAdjacentStepValueModule(Current.handlers.getValue(), if p3 > 0 then SliderStepDirectionModule.Increment else SliderStepDirectionModule.Decrement, Current.range, Current.step))
		end
		
		local function stopStepping(p3)
			-- upvalues: Input (ref), A (ref), SpawnedThread (ref)
			if p3 ~= nil and p3 ~= Input then return end
			Input = nil
			A = 0
			
			if SpawnedThread then
				task.cancel(SpawnedThread)
				SpawnedThread = nil
			end
		end
		
		local function startStepping(Input1, p3: number)
			-- upvalues: Input (ref), A (ref), SpawnedThread (ref), UseRefResult (upval), SliderStepDirectionModule (upval), CalculateAdjacentStepValueModule (upval), performStep (copy), getRepeatInterval (upval)
			if Input1 == Input and p3 == A then return end
			Input = nil
			A = 0
			
			if SpawnedThread then
				task.cancel(SpawnedThread)
				SpawnedThread = nil
			end
			Input = Input1
			A = p3
			performStep(p3)
			SpawnedThread = task.spawn(function()
				-- upvalues: Input (upval), Input1 (copy), A (upval), p3 (copy), UseRefResult (upval), SliderStepDirectionModule (upval), CalculateAdjacentStepValueModule (upval), performStep (upval), getRepeatInterval (upval)
				task.wait(0.4)
				local Count = 0
				while Input == Input1 and A == p3 do
					performStep(p3)
					Count += 1
					local Step: number = UseRefResult.current.step
					task.wait(getRepeatInterval(Count, Step))
				end
			end)
		end
		
		local function evaluateInput(Input1)
			-- upvalues: ConstantsModule (upval), UseRefResult (upval), p2 (upval), startStepping (copy), B (ref), C (ref), Input (ref), A (ref), SpawnedThread (ref), getStepSignForKeyCode (upval), isExitKey (upval)
			if isExitKey(Input1.KeyCode) then
				UseRefResult.current.handlers.onExit()
				
				return
			end
			local KeyCode = Input1.KeyCode
			local StepSignForKeyCode = getStepSignForKeyCode(KeyCode, p2)
			
			if StepSignForKeyCode then
				startStepping(Input1, StepSignForKeyCode)
				
				return
			end
			if table.find(ConstantsModule.analogStep, Input1.KeyCode) then
				local Y = if p2 then Input1.Position.Y else Input1.Position.X
				
				if ConstantsModule.thumbstickDeadzone <= math.abs(Y) then
					local D: number = if Y > 0 then 1 else -1
					local Enabled: boolean = B ~= 0 and D ~= B
					C = if Enabled then C + 1 else 0
					
					if not (Enabled and C < 3) then
						B = D
						startStepping(Input1, D)
						
						return
					elseif Input1 ~= nil and Input1 ~= Input then
						return
					end
					Input = nil
					A = 0
					
					if SpawnedThread then
						task.cancel(SpawnedThread)
						SpawnedThread = nil
					end
				else
					B = 0
					C = 0
					
					if Input1 ~= nil and Input1 ~= Input then return end
					Input = nil
					A = 0
					
					if SpawnedThread then
						task.cancel(SpawnedThread)
						SpawnedThread = nil
					end
				end
			end
		end
		
		local Connections = {
			ServicesModule.UserInputService.InputBegan:Connect(evaluateInput),
			ServicesModule.UserInputService.InputChanged:Connect(evaluateInput),
			ServicesModule.UserInputService.InputEnded:Connect(function(Input1)
				-- upvalues: ConstantsModule (upval), B (ref), C (ref), Input (ref), A (ref), SpawnedThread (ref)
				if table.find(ConstantsModule.analogStep, Input1.KeyCode) then
					B = 0
					C = 0
				end
				if Input1 ~= nil and Input1 ~= Input then return end
				Input = nil
				A = 0
				
				if SpawnedThread then
					task.cancel(SpawnedThread)
					SpawnedThread = nil
				end
			end)
		}
		
		return function()
			-- upvalues: Input (ref), A (ref), SpawnedThread (ref), Connections (copy)
			Input = nil
			A = 0
			
			if SpawnedThread then
				task.cancel(SpawnedThread)
				SpawnedThread = nil
			end
			for _, Connection in Connections do
				Connection:Disconnect()
			end
		end
	end, { p1, p2 })
end