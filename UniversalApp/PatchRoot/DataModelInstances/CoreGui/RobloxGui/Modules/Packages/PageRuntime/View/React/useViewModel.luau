local Parent = script:FindFirstAncestor("PageRuntime").Parent
local CreatePropsGetterModule = require(Parent.PageRuntime.createPropsGetter)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)

local function read(Callback)
	return Callback(false)
end

return function(p1)
	-- upvalues: TypedReactModule (copy), CreatePropsGetterModule (copy), SignalsReactModule (copy), read (copy)
	SignalsReactModule.useSignalState((TypedReactModule.useMemo(function()
		-- upvalues: CreatePropsGetterModule (upval), p1 (copy)
		return (CreatePropsGetterModule(p1))
	end, { p1 })))
	
	return read
end