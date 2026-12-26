-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local OpenNativeClosePromptModule = require(script.Parent.Parent.Actions.OpenNativeClosePrompt)

return function(GuiService, p1, p2)
	-- upvalues: OpenNativeClosePromptModule (copy)
	local function getDisplayCount(): number --[[ Line: 7 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: p1 (copy)
		return tonumber(p1:GetItem("NativeCloseLuaPromptDisplayCount")) or 0
	end
	
	local function setDisplayCount(A) --[[ Line: 11 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: p1 (copy)
		p1:SetItem("NativeCloseLuaPromptDisplayCount", (tostring(A)))
		p1:flush()
	end
	
	local NotificationTypeList = GuiService:GetNotificationTypeList()
	
	return function(p3)
		-- upvalues: p1 (copy), p2 (copy), GuiService (copy), NotificationTypeList (copy), OpenNativeClosePromptModule (upval), setDisplayCount (copy), getDisplayCount (copy)
		local ClosingApp = p3:getState().nativeClosePrompt.closingApp
		local DisplayCount: number = getDisplayCount()
		
		if ClosingApp or p2 <= DisplayCount then
			GuiService:BroadcastNotification("", NotificationTypeList.NATIVE_EXIT)
		else
			p3:dispatch(OpenNativeClosePromptModule())
			setDisplayCount(DisplayCount + 1)
		end
	end
end