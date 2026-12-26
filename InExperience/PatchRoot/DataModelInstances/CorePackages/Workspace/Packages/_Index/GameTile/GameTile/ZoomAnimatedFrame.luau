-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script:FindFirstAncestor("GameTile").Parent
local ReactModule = require(Parent.React)
local OtterModule = require(Parent.Otter)

function ZoomAnimatedFrame(p1)
	-- upvalues: ReactModule (copy), OtterModule (copy)
	local IsZoomEnabled = p1.isZoomEnabled
	local UseRefResult = ReactModule.useRef(nil)
	
	if UseRefResult.current == nil then
		UseRefResult.current = OtterModule.createSingleMotor(0)
	end
	assert(UseRefResult.current, "zoomMotorRef should always exist; assert only needed for the linter")
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), UseBindingResult2 (copy)
		UseRefResult.current:onStep(UseBindingResult2)
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), OtterModule (upval), IsZoomEnabled (copy), p1 (copy)
		UseRefResult.current:setGoal(OtterModule.spring(if IsZoomEnabled then 1 else 0, { frequency = if p1.reducedMotion then 200 else 6.5 }))
	end, { IsZoomEnabled })
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Position = UseBindingResult:map(function(A: number): UDim2
			-- upvalues: p1 (copy)
			local B = if A > 0.9 then 1 else A
			
			return UDim2.fromOffset(-p1.expansionOffsetX * B / 2, -p1.expansionOffsetTop * B)
		end),
		Size = UseBindingResult:map(function(A: number): UDim2
			-- upvalues: p1 (copy)
			local B = if A > 0.9 then 1 else A
			
			return UDim2.new(1, p1.expansionOffsetX * B, 1, p1.expansionOffsetTop * B + p1.expansionOffsetBottom * B)
		end)
	}, p1.children)
end

return ZoomAnimatedFrame