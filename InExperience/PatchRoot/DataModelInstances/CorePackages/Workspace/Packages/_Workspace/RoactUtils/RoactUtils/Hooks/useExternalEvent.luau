-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("RoactUtils").Parent
local _ = require(Parent.ReactUtils)
local ReactModule = require(Parent.React)

return function(Signal, Callback)
	-- upvalues: ReactModule (copy)
	ReactModule.useEffect(function()
		-- upvalues: Signal (copy), Callback (copy)
		if Signal == nil then
			return nil
		else
			local Connection = Signal:Connect(Callback)
			
			return function()
				-- upvalues: Connection (copy)
				Connection:Disconnect()
			end
		end
	end, { Signal, Callback })
end