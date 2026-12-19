local InstanceProxyModule = require(script.Parent.InstanceProxy)
local Module = {}
Module.__index = Module

function Module.mockInstance(p1, p2)
	-- upvalues: InstanceProxyModule (copy)
	local IntoProxy = p1._intoProxyMap[p2]
	
	if IntoProxy == nil then
		IntoProxy = InstanceProxyModule.new(p2)
		p1._intoProxyMap[p2] = IntoProxy
		p1._intoProxyMap[IntoProxy] = IntoProxy
		p1._intoProxyMap[IntoProxy.spy] = IntoProxy
		p1._intoProxyMap[IntoProxy.controls] = IntoProxy
	end
	return IntoProxy
end

function Module.intoProxy(p1, p2)
	return p1._intoProxyMap[p2]
end

return {
	new = function()
		-- upvalues: Module (copy)
		return (setmetatable({ _intoProxyMap = {} }, Module))
	end
}