local Parent = script:FindFirstAncestor("Components").Parent.Parent
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local EngineMembersModule = require(Parent.EngineSignals.engineMembers)

local function generateShimmerGradient(p1): ColorSequence
	local Interpolated = p1:Lerp(Color3.new(0, 0, 0), 0.2)
	
	return ColorSequence.new({
		ColorSequenceKeypoint.new(0, p1),
		ColorSequenceKeypoint.new(0.25, Interpolated),
		ColorSequenceKeypoint.new(0.5, (p1:Lerp(Color3.new(1, 1, 1), 0.8))),
		ColorSequenceKeypoint.new(0.75, Interpolated),
		ColorSequenceKeypoint.new(1, p1)
	})
end

return function(Enabled, p1: number, p2: number, p3, p4)
	-- upvalues: TypedFoundationHooksReactModule (copy), TypedReactModule (copy), EngineMembersModule (copy), generateShimmerGradient (copy)
	local UsePreferencesResult = TypedFoundationHooksReactModule.usePreferences()
	local UsePulseBindingResult = TypedFoundationHooksReactModule.usePulseBinding(0.75)
	local UseBindingResult, UseBindingResult2 = TypedReactModule.useBinding(0)
	local Plain: string = if Enabled == false then "plain" elseif UsePreferencesResult.reducedMotion then "pulse" else "shimmer"
	local Largest: number = if p1 == nil then 0.75 else math.max(p1, 0)
	local v1 = if p2 == nil or p2 <= 0 then 1.05 else p2
	TypedReactModule.useEffect(function()
		-- upvalues: Plain (copy), EngineMembersModule (upval), UseBindingResult2 (copy)
		if Plain == "shimmer" then
			local Total = 0
			local Connection = EngineMembersModule.heartbeat():Connect(function(Amount)
				-- upvalues: Total (ref), UseBindingResult2 (upval)
				Total += Amount
				UseBindingResult2(Total)
			end)
			
			return function()
				-- upvalues: Connection (copy)
				Connection:Disconnect()
			end
		else
			return nil
		end
	end, { Plain })
	
	return {
		mode = Plain,
		pulseStyle = TypedReactModule.useMemo(function()
			-- upvalues: Plain (copy), UsePulseBindingResult (copy), p3 (copy), p4 (copy)
			return if Plain == "pulse" then UsePulseBindingResult:map(function(p5: number)
				-- upvalues: p3 (upval), p4 (upval)
				return { Color3 = p3, Transparency = math.min(p4 + p5 * 0.1, 1) }
			end) else nil
		end, { Plain, UsePulseBindingResult, p3, p4 }),
		offset = TypedReactModule.useMemo(function()
			-- upvalues: Plain (copy), UseBindingResult (copy), Largest (copy), v1 (copy)
			return if Plain == "shimmer" then UseBindingResult:map(function(p5): Vector2
				-- upvalues: Largest (upval), v1 (upval)
				return Vector2.new(p5 * Largest % v1 - v1 / 2, 0)
			end) else nil
		end, { Plain, UseBindingResult, Largest, v1 }),
		gradient = TypedReactModule.useMemo(function()
			-- upvalues: Plain (copy), generateShimmerGradient (upval), p3 (copy)
			return if Plain == "shimmer" then generateShimmerGradient(p3) else nil
		end, { Plain, p3 })
	}
end