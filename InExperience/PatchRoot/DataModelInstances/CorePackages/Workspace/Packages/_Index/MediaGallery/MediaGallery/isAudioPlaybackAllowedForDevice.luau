-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("MediaGallery").Parent
local SystemInfoProtocol = require(Parent.SystemInfoProtocol).SystemInfoProtocol
local FStringLuaAppEdpAudioManufacturerDenyList = require(Parent.SharedFlags).FStringLuaAppEdpAudioManufacturerDenyList
local Flag = nil

return function(): boolean
	-- upvalues: Flag (ref), SystemInfoProtocol (copy), FStringLuaAppEdpAudioManufacturerDenyList (copy)
	if Flag == nil then
		Flag = true
		pcall(function()
			-- upvalues: SystemInfoProtocol (upval), FStringLuaAppEdpAudioManufacturerDenyList (upval), Flag (upval)
			local SystemInfo = SystemInfoProtocol.default:getSystemInfo({ SystemInfoProtocol.InfoNames.MANUFACTURER })
			
			if typeof(SystemInfo.manufacturer) == "string" then
				for i in FStringLuaAppEdpAudioManufacturerDenyList:gmatch("(%w+)") do
					if typeof(i) == "string" and string.lower(i) == string.lower(SystemInfo.manufacturer) then
						Flag = false
					end
				end
			end
		end)
		
		return Flag
	else
		return Flag
	end
end