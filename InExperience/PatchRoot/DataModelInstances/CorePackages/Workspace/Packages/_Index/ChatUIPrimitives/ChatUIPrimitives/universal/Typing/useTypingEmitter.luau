local ReactModule = require(script:FindFirstAncestor("ChatUIPrimitives").Parent.React)
local _ = require(script.Parent.TypingTypes)
local CreateTypingEmitterModule = require(script.Parent.createTypingEmitter)
local GetTypingTransportModule = require(script.Parent.getTypingTransport)

return function(p1)
	-- upvalues: GetTypingTransportModule (copy), ReactModule (copy), CreateTypingEmitterModule (copy)
	local Transport = if p1.isEnabled then p1.transport or GetTypingTransportModule() else nil
	local Clock = p1.clock
	local Destination = p1.destination
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef({ draft = "", isFocused = false })
	ReactModule.useEffect(function()
		-- upvalues: Transport (copy), UseRefResult1 (copy), CreateTypingEmitterModule (upval), Clock (copy), UseRefResult (copy)
		if Transport == nil then
			UseRefResult1.current = { draft = "", isFocused = false }
			
			return nil
		else
			local TypingEmitterModule = CreateTypingEmitterModule({ transport = Transport, clock = Clock })
			TypingEmitterModule.setFocused(UseRefResult1.current.isFocused)
			TypingEmitterModule.setDraft(UseRefResult1.current.draft)
			UseRefResult.current = TypingEmitterModule
			
			return function()
				-- upvalues: UseRefResult (upval), TypingEmitterModule (copy)
				UseRefResult.current = nil
				TypingEmitterModule.destroy()
			end
		end
	end, { Transport, Clock })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), Destination (copy)
		local Current = UseRefResult.current
		
		if Current then
			Current.setDestination(Destination)
		end
	end, { Transport, Clock, Destination })
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseRefResult1 (copy), UseRefResult (copy)
		return {
			setDraft = function(Draft)
				-- upvalues: UseRefResult1 (upval), UseRefResult (upval)
				UseRefResult1.current.draft = Draft
				local Current = UseRefResult.current
				
				if Current then
					Current.setDraft(Draft)
				end
			end,
			setFocused = function(IsFocused)
				-- upvalues: UseRefResult1 (upval), UseRefResult (upval)
				UseRefResult1.current.isFocused = IsFocused
				local Current = UseRefResult.current
				
				if Current then
					Current.setFocused(IsFocused)
				end
			end
		}
	end, {})
	
	return if Transport then UseMemoResult else nil
end