-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ReactModule = require(game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Parent.React)

return function(p1, p2)
	-- upvalues: ReactModule (copy)
	ReactModule.useEffect(function()
		-- upvalues: p2 (copy), p1 (copy)
		for _, Value in p2 do
			local Current = Value.current
			
			if Current ~= nil then
				if p1 then
					Current.TextEditable = false
					Current.Active = false
					Current:ReleaseFocus()
				else
					Current.TextEditable = true
					Current.Active = true
				end
			end
		end
	end, { p1 })
end