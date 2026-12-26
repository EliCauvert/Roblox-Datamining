-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local Parent = RecycledInlineLayout.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local ReportSizeContextModule = require(RecycledInlineLayout.Adapter.ReportSizeContext)
local ReactiveModule = require(RecycledInlineLayout.Utils.Reactive)
local Flag = false

return function(Callback)
	-- upvalues: ReactModule (copy), ReportSizeContextModule (copy), Flag (ref), ReactiveModule (copy), SignalsModule (copy)
	local UseContextResult = ReactModule.useContext(ReportSizeContextModule) or nil
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseContextResult (copy), Flag (upval), ReactiveModule (upval), Callback (copy)
		if UseContextResult ~= nil then
			local PeekResult = ReactiveModule.peek(Callback)
			
			if PeekResult ~= nil then
				UseContextResult(PeekResult)
			end
		elseif not Flag then
			Flag = true
			warn("useReportedSize does nothing outside an Atomic Leaf's view (a Leaf without split)")
		end
	end)
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseContextResult (copy), Callback (copy), ReactiveModule (upval), ReactModule (upval), SignalsModule (upval)
		if UseContextResult == nil then
			return nil
		end
		local function reportValue(p1) --[[ Line: 43 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: UseContextResult (upval)
			if p1 ~= nil then
				UseContextResult(p1)
			end
		end
		
		if ReactiveModule.isBinding(Callback) then
			return ReactModule.__subscribeToBinding(Callback, reportValue)
		elseif ReactiveModule.isSignal(Callback) then
			return SignalsModule.createEffect(function(p1)
				-- upvalues: Callback (copy), UseContextResult (upval), reportValue (copy)
				local CallbackResult = Callback(p1)
				reportValue(CallbackResult)
			end)
		else
			return nil
		end
	end, { UseContextResult, Callback })
end