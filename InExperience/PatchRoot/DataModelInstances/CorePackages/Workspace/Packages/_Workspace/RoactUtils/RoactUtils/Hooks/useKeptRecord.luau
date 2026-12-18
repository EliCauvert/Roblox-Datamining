local ReactModule = require(script:FindFirstAncestor("RoactUtils").Parent.React)
local UseKeptRefModule = require(script.Parent.useKeptRef)
local Frozen = table.freeze({})

return function(p1, Identity, Callback)
	-- upvalues: UseKeptRefModule (copy), ReactModule (copy), Frozen (copy)
	local UseKeptRefModuleResult = UseKeptRefModule(p1, nil)
	local UseRefResult = ReactModule.useRef(nil)
	
	if UseRefResult.current == nil then
		local Current = UseKeptRefModuleResult.current
		UseRefResult.current = if Current == nil or Current.identity ~= Identity then table.freeze({ identity = Identity, record = Callback() }) else Current
	end
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseRefResult (copy), Identity (copy), UseKeptRefModuleResult (copy)
		local Current = UseRefResult.current
		local Current1 = if Current.identity == Identity then Current else table.freeze({ identity = Identity, record = Current.record })
		UseRefResult.current = Current1
		UseKeptRefModuleResult.current = Current1
	end, {
		if Identity == nil then Frozen else Identity,
		UseKeptRefModuleResult
	})
	
	return UseRefResult.current.record
end