-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local AppChatNetworkingModule = require(AppChat.Parent.AppChatNetworking)
local LoggerModule = require(AppChat.Logger)

return function(p1)
	-- upvalues: AppChatNetworkingModule (copy), LoggerModule (copy)
	return function(p2)
		-- upvalues: AppChatNetworkingModule (upval), p1 (copy), LoggerModule (upval)
		p2:dispatch(AppChatNetworkingModule.rodux.UpdateTypingStatus.API(p1)):catch(function(Err)
			-- upvalues: LoggerModule (upval)
			LoggerModule:error(`AppChatNetworking failure in updateTypingStatus, Status: {tostring(Err)}`)
		end)
	end
end