local SduiPageListAdapterReact = require(script:FindFirstAncestor("SduiPage").Parent.Host.hostScoped)("SduiPage.listAdapterReact", function(_)
	local Callback = nil
	local v1 = nil
	
	return {
		set = function(p1)
			-- upvalues: Callback (ref), v1 (ref)
			Callback = p1
			v1 = nil
		end,
		get = function()
			-- upvalues: v1 (ref), Callback (ref)
			if v1 == nil and Callback ~= nil then
				v1 = Callback()
			end
			return v1
		end,
		dispose = function()
			-- upvalues: Callback (ref), v1 (ref)
			Callback = nil
			v1 = nil
		end
	}
end)

return function()
	-- upvalues: SduiPageListAdapterReact (copy)
	return SduiPageListAdapterReact.get()
end