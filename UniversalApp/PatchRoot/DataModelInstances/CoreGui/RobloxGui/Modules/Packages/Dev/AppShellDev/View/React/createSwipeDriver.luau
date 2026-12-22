return function()
	local v1 = nil
	
	return {
		wrap = function(Callback)
			-- upvalues: v1 (ref)
			return function(p1, p2)
				-- upvalues: Callback (copy), v1 (upval)
				local CallbackResult = Callback(p1, p2)
				v1 = CallbackResult
				
				return CallbackResult
			end
		end,
		swipe = function(p1)
			-- upvalues: v1 (ref)
			local Callback: (any, any, any) -> () = v1
			assert(Callback ~= nil, "no swipe handler built yet: mock swipeHandler with wrap before AppShellReact loads")
			Callback(Instance.new("Frame"), p1, 1)
		end
	}
end