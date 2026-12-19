local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local PicomatchModule = require(Parent.Picomatch)
local _ = require(Parent.JestTypes)
local NewResult = LuauPolyfillModule.Map.new()
local config = { dot = true }

return {
	default = function(p1)
		-- upvalues: Array (copy), NewResult (copy), PicomatchModule (copy), config (copy), Boolean (copy)
		if #p1 == 0 then
			return function(): boolean
				return false
			end
		else
			local MapResult = Array.map(p1, function(p2)
				-- upvalues: NewResult (upval), PicomatchModule (upval), config (upval), Boolean (upval)
				if not NewResult:has(p2) then
					local PicomatchModuleResult = PicomatchModule(p2, config, true)
					NewResult:set(p2, {
						isMatch = PicomatchModuleResult,
						negated = PicomatchModuleResult.state.negated or Boolean.toJSBoolean(PicomatchModuleResult.state.negatedExtglob)
					})
				end
				return (NewResult:get(p2))
			end)
			
			return function(p2)
				-- upvalues: MapResult (copy), Boolean (upval)
				local Enabled: boolean? = nil
				local Count = 0
				
				for i = 1, #MapResult do
					local MapResultEntry = MapResult[i]
					local IsMatchFunction = MapResultEntry.isMatch
					local Negated = MapResultEntry.negated
					
					if Negated then
						Count += 1
					end
					local IsMatch = IsMatchFunction(p2)
					
					if IsMatch or not Negated then
						if IsMatch and not Negated then
							Enabled = true
						end
					else
						Enabled = false
					end
				end
				return if Count == #MapResult then Enabled ~= false else Boolean.toJSBoolean(Enabled)
			end
		end
	end
}