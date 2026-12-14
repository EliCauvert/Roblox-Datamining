local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local ReactModule = require(script:FindFirstAncestor("Foundation").Parent.React)

return function(p1, Callback1)
	-- upvalues: ReactCompilerRuntimeModule (copy), ReactModule (copy)
	local Callback = nil
	local CResult = ReactCompilerRuntimeModule.c(3)
	local UseStateResult, UseStateResult2 = ReactModule.useState(p1 or false)
	Callback = UseStateResult2
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), Callback (ref)
		if p1 ~= nil then
			Callback(p1)
		end
	end, { p1 })
	local CResultEntry: (any) -> () = CResult[3]
	
	if CResult[1] ~= p1 or CResult[2] ~= Callback1 then
		CResultEntry = function(p2)
			-- upvalues: p1 (copy), Callback (ref), Callback1 (copy)
			if p1 == nil then
				Callback(p2)
			end
			Callback1(p2)
		end
		
		CResult[1] = p1
		CResult[2] = Callback1
		CResult[3] = CResultEntry
	end
	return UseStateResult, CResultEntry
end