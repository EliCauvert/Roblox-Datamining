local _ = script:FindFirstAncestor("Host").Parent
local Linking = require(script.Parent.createLogger)("Linking")

local function _(p1)
	return if type(p1) == "string" then p1 else tostring(p1)
end

return function(Callback)
	-- upvalues: Linking (copy)
	return {
		isRegistered = function(Url)
			-- upvalues: Linking (upval)
			local Success, Result = pcall(function()
				-- upvalues: Url (copy)
				return game:GetService("LinkingService"):IsUrlRegistered(Url)
			end)
			
			if Success then
				return { status = "checked", registered = Result == true }
			else
				Linking.warning("the engine's link registration check failed", {
					error = if type(Result) == "string" then Result else tostring(Result)
				})
				
				return {
					status = "failed",
					detail = if type(Result) == "string" then Result else tostring(Result)
				}
			end
		end,
		routeUrl = function(Url)
			-- upvalues: Callback (copy), Linking (upval)
			local Intent = "unavailable"
			local Success, Result = pcall(function()
				-- upvalues: Callback (upval), Url (copy), Intent (ref)
				local LinkingService = game:GetService("LinkingService")
				
				if Callback("EnableDLICInternalIngressSeeding") then
					local LuaInternal = LinkingService:CreateInternalDlic(Url, "lua_internal")
					
					if LuaInternal ~= nil and LuaInternal ~= "" then
						LinkingService:DetectDlic(LuaInternal)
						Intent = "seeded"
						
						return
					end
					Intent = "seedFailed"
				end
				LinkingService:DetectUrl(Url)
			end)
			
			if Success then
				return { status = "sent", intent = Intent }
			else
				Linking.error("handing a link to the engine failed", {
					error = if type(Result) == "string" then Result else tostring(Result)
				})
				
				return {
					status = "failed",
					detail = if type(Result) == "string" then Result else tostring(Result)
				}
			end
		end,
		openInBrowser = function(Url): string
			-- upvalues: Linking (upval)
			local Success, Result = pcall(function()
				-- upvalues: Url (copy)
				return game:GetService("LinkingService"):OpenUrl(Url)
			end)
			
			if Success then
				return if Result == true then "opened" else "refused"
			else
				Linking.error("opening a link outside the app failed", {
					error = if type(Result) == "string" then Result else tostring(Result)
				})
				
				return "failed"
			end
		end
	}
end