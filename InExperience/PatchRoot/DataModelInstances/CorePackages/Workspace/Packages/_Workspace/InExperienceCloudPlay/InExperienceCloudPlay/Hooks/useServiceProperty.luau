-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local InExperienceCloudPlay = script:FindFirstAncestor("InExperienceCloudPlay")
local ReactModule = require(InExperienceCloudPlay.Parent.React)
local _ = require(InExperienceCloudPlay.getCloudClientService)

return function(Object, PropertyName)
	-- upvalues: ReactModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(if Object then Object[PropertyName] else nil)
	ReactModule.useEffect(function()
		-- upvalues: Object (copy), PropertyName (copy), UseStateResult2 (copy)
		if Object then
			local Connection = Object:GetPropertyChangedSignal(PropertyName):Connect(function()
				-- upvalues: UseStateResult2 (upval), Object (upval), PropertyName (upval)
				UseStateResult2(Object[PropertyName])
			end)
			
			return function()
				-- upvalues: Connection (copy)
				Connection:Disconnect()
			end
		else
			return nil
		end
	end, { Object, PropertyName })
	
	return UseStateResult
end