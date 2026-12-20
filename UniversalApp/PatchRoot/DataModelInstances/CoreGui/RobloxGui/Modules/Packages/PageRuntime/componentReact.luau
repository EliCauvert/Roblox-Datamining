local function _()
	return require(script.Parent.View.React.componentView)
end

return function(p1)
	local v1 = nil
	
	return function()
		-- upvalues: v1 (ref), p1 (copy)
		if v1 == nil then
			local v2 = require(script.Parent.View.React.componentView)(p1.react(), p1.memo)
			v1 = v2
			
			return v2
		else
			return v1
		end
	end
end