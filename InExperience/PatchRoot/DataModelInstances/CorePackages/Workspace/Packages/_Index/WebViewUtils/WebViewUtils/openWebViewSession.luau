-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local GetFFlagEnableUnifiedWebViewsFunction = require(script:FindFirstAncestor("WebViewUtils").Parent.SharedFlags).GetFFlagEnableUnifiedWebViews
local BrowserService = game:GetService("BrowserService")
local HttpService = game:GetService("HttpService")
local WebViewService = game:GetService("WebViewService")

local function openUnified(Url, Title, Callback)
	-- upvalues: WebViewService (copy)
	local Connection = nil
	local Flag = false
	
	local function stopListening() --[[ Line: 29 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Connection (ref)
		if Connection ~= nil then
			Connection:Disconnect()
			Connection = nil
		end
	end
	
	local function close() --[[ Line: 38 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Flag (ref), Connection (ref), WebViewService (upval), stopListening (copy)
		if Flag then return end
		Flag = true
		stopListening()
		WebViewService:CloseWindow()
	end
	
	Connection = WebViewService.OnWindowClosed:Connect(function()
		-- upvalues: Flag (ref), Connection (ref), WebViewService (upval), Callback (copy), stopListening (copy), close (copy)
		close()
		if Callback then
			Callback()
		end
	end)
	WebViewService:OpenWindow(Url, Title, true)
	
	return close, stopListening
end

local function openBrowser(Url, Title, Callback)
	-- upvalues: BrowserService (copy), HttpService (copy)
	local Connection = nil
	local Flag = false
	
	local function stopListening() --[[ Line: 64 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Connection (ref)
		if Connection ~= nil then
			Connection:Disconnect()
			Connection = nil
		end
	end
	
	if Callback then
		Connection = BrowserService.BrowserWindowClosed:Connect(function()
			-- upvalues: Flag (ref), Connection (ref), Callback (copy), stopListening (copy)
			Flag = true
			stopListening()
			Callback()
		end)
	end
	BrowserService:SendCommand(HttpService:JSONEncode({
		command = "open",
		visible = true,
		isGenericWebview = true,
		enableOverlayReplacement = true,
		url = Url,
		title = Title
	}))
	
	return function()
		-- upvalues: Flag (ref), Connection (ref), BrowserService (upval), stopListening (copy)
		if Flag then return end
		Flag = true
		stopListening()
		BrowserService:CloseBrowserWindow()
	end, stopListening
end

return function(Url, Title, p1)
	-- upvalues: GetFFlagEnableUnifiedWebViewsFunction (copy), openUnified (copy), openBrowser (copy)
	if GetFFlagEnableUnifiedWebViewsFunction() then
		return openUnified(Url, Title, p1)
	else
		return openBrowser(Url, Title, p1)
	end
end