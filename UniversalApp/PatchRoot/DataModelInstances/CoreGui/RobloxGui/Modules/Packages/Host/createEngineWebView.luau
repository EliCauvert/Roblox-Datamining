local _ = script:FindFirstAncestor("Host").Parent
local WebView = require(script.Parent.createLogger)("WebView")

local function _(p1)
	return if type(p1) == "string" then p1 else tostring(p1)
end

return function(Callback3, Callback, p1)
	-- upvalues: WebView (copy)
	local function callCaught(Source, OnClosed, ...)
		-- upvalues: WebView (upval), p1 (copy)
		local Success, Result = pcall(OnClosed, ...)
		
		if not Success then
			WebView.error("a web view callback threw", {
				source = Source,
				error = if type(Result) == "string" then Result else tostring(Result)
			})
			pcall(p1, if type(Result) == "string" then Result else tostring(Result), { source = `WebView.{Source}` })
		end
	end
	
	local List = {}
	local t = {}
	local Count = 0
	local config = { isOpen = false }
	local Tbl = {}
	local CoreGuiNavigationEnabled = nil
	
	local function _()
		-- upvalues: List (copy)
		local Entry = List[1]
		
		return if Entry == nil or Entry.state ~= "open" then nil else Entry
	end
	
	local function setCoreGuiNavigation(p2)
		-- upvalues: CoreGuiNavigationEnabled (ref), WebView (upval)
		local Success, Result = pcall(function()
			-- upvalues: p2 (copy), CoreGuiNavigationEnabled (upval)
			local GuiService = game:GetService("GuiService")
			
			if p2 then
				if CoreGuiNavigationEnabled ~= nil then
					GuiService.CoreGuiNavigationEnabled = CoreGuiNavigationEnabled
					CoreGuiNavigationEnabled = nil
				end
				return
			elseif CoreGuiNavigationEnabled == nil then
				CoreGuiNavigationEnabled = GuiService.CoreGuiNavigationEnabled
				GuiService.CoreGuiNavigationEnabled = false
				
				return
			else
			end
		end)
		
		if not Success then
			WebView.warning("setting core gui navigation for a web view failed", {
				error = if type(Result) == "string" then Result else tostring(Result)
			})
		end
	end
	
	local Count1 = 0
	
	local function closeWindow()
		-- upvalues: Count1 (ref), WebView (upval)
		Count1 += 1
		local Success, Result = pcall(function()
			game:GetService("WebViewService"):CloseWindow()
		end)
		task.defer(function()
			-- upvalues: Count1 (upval)
			Count1 -= 1
		end)
		
		if not Success then
			WebView.error("closing a web view failed", {
				error = if type(Result) == "string" then Result else tostring(Result)
			})
		end
	end
	
	local Callback1 = nil
	local Callback2 = nil
	
	local _ = function()
		-- upvalues: List (copy), setCoreGuiNavigation (copy)
		local Entry = List[1]
		
		if (if Entry == nil or Entry.state ~= "open" then nil else Entry) == nil then
			setCoreGuiNavigation(true)
		end
	end
	
	local function finish(Value, p2)
		-- upvalues: List (copy), config (ref), Callback (copy), callCaught (copy), Callback1 (ref), setCoreGuiNavigation (copy), Callback2 (ref)
		if Value.state == "closed" then return end
		local IsOpen = Value.state == "open"
		Value.state = "closed"
		local FoundIndex: number? = table.find(List, Value)
		
		if FoundIndex ~= nil then
			table.remove(List, FoundIndex)
		end
		if IsOpen and p2 then
			config = {
				isOpen = false,
				url = config.url,
				openedAt = config.openedAt,
				closedAt = if config.isOpen or config.closedAt == nil then Callback() else config.closedAt
			}
		end
		if p2 and Value.request.onClosed then
			callCaught("onClosed", Value.request.onClosed)
		end
		Callback1()
		local Entry = List[1]
		
		if (if Entry == nil or Entry.state ~= "open" then nil else Entry) == nil then
			setCoreGuiNavigation(true)
		end
		Callback2()
	end
	
	local function connectEngine(): boolean
		-- upvalues: Tbl (ref), Count1 (ref), List (copy), closeWindow (copy), finish (copy), callCaught (copy), t (copy), WebView (upval)
		if #Tbl > 0 then
			return true
		end
		local List1 = {}
		local Success, Result = pcall(function()
			-- upvalues: List1 (copy), Count1 (upval), List (upval), closeWindow (upval), finish (upval), callCaught (upval), t (upval)
			local WebViewService = game:GetService("WebViewService")
			table.insert(List1, WebViewService.OnWindowClosed:Connect(function()
				-- upvalues: Count1 (upval), List (upval), closeWindow (upval), finish (upval)
				if Count1 > 0 then return end
				local Entry = List[1]
				local Entry1 = if Entry == nil or Entry.state ~= "open" then nil else Entry
				
				if Entry1 ~= nil then
					closeWindow()
					finish(Entry1, true)
				end
			end))
			table.insert(List1, WebViewService.OnJavaScriptCall:Connect(function(Content)
				-- upvalues: Count1 (upval), List (upval), callCaught (upval), t (upval)
				local Entry1 = nil
				if Count1 == 0 then
					local Entry = List[1]
					Entry1 = (if Entry == nil or Entry.state ~= "open" then nil else Entry) or nil
				else
					Entry1 = nil
				end
				if Entry1 ~= nil and Entry1.request.onMessage then
					callCaught("onMessage", Entry1.request.onMessage, Content)
				end
				for _, value in t do
					callCaught("onAnyMessage", value, Content)
				end
			end))
		end)
		
		if Success then
			Tbl = List1
			
			return true
		end
		for _, Connection in List1 do
			Connection:Disconnect()
		end
		WebView.error("listening to the engine's web view failed", {
			error = if type(Result) == "string" then Result else tostring(Result)
		})
		
		return false
	end
	
	Callback2 = function()
		-- upvalues: List (copy), t (copy), Tbl (ref)
		if #List > 0 or next(t) ~= nil then return end
		for _, Connection in Tbl do
			Connection:Disconnect()
		end
		table.clear(Tbl)
	end
	
	local function openWindow(Value)
		-- upvalues: Callback3 (copy), WebView (upval), List (copy), Callback2 (ref), Callback1 (ref), config (ref), Callback (copy), setCoreGuiNavigation (copy)
		local Request = Value.request
		local Success, Result = pcall(function()
			-- upvalues: Callback3 (upval), Request (copy), Value (copy)
			local WebViewService = game:GetService("WebViewService")
			
			if not Callback3("WebViewHasHideHeader") then
				WebViewService:OpenWindow(Request.url, Request.title, Value.isVisible, "", Request.transitionAnimation, Request.showDomainAsTitle)
				
				return
			end
			local config = {
				Title = Request.title,
				IsVisible = if Request.isVisible == nil and Value.isVisible then nil else Value.isVisible,
				TransitionAnimation = Request.transitionAnimation,
				BackButtonVisible = Request.hasBackButton,
				HideHeader = Request.hideHeader,
				ShowDomainAsTitle = Request.showDomainAsTitle
			}
			
			if config.Title == nil and config.IsVisible == nil and config.TransitionAnimation == nil and config.BackButtonVisible == nil and config.HideHeader == nil and config.ShowDomainAsTitle == nil then
				WebViewService:OpenWindowV2(Request.url, nil)
				
				return
			else
				WebViewService:OpenWindowV2(Request.url, config)
			end
		end)
		
		if Success then
			config = {
				isOpen = true,
				url = Request.url,
				openedAt = if config.isOpen and config.openedAt ~= nil then config.openedAt else Callback(),
				closedAt = config.closedAt
			}
			setCoreGuiNavigation(false)
			
			return
		end
		WebView.error("opening a web view failed", {
			error = if type(Result) == "string" then Result else tostring(Result)
		})
		Value.state = "closed"
		local FoundIndex: number? = table.find(List, Value)
		
		if FoundIndex ~= nil then
			table.remove(List, FoundIndex)
		end
		Callback2()
		Callback1()
	end
	
	Callback1 = function()
		-- upvalues: List (copy), connectEngine (copy), Callback1 (ref), openWindow (copy)
		local Entry = List[1]
		
		if Entry == nil or Entry.state ~= "waiting" then return end
		Entry.state = "open"
		
		if connectEngine() then
			openWindow(Entry)
			
			return
		else
			Entry.state = "closed"
			table.remove(List, 1)
			Callback1()
		end
	end
	
	return {
		open = function(Request)
			-- upvalues: List (copy), Callback1 (ref), WebView (upval), closeWindow (copy), finish (copy)
			local config = {
				state = "waiting",
				request = Request,
				isVisible = Request.isVisible ~= false
			}
			table.insert(List, config)
			Callback1()
			
			return {
				setVisible = function(IsVisible)
					-- upvalues: config (copy), Request (copy), WebView (upval)
					config.isVisible = IsVisible
					
					if config.state ~= "open" then return end
					local Success, Result = pcall(function()
						-- upvalues: Request (upval), IsVisible (copy)
						game:GetService("WebViewService"):MutateWindow(Request.url, Request.title, IsVisible, "", Request.transitionAnimation, Request.showDomainAsTitle)
					end)
					
					if not Success then
						WebView.error("changing a web view failed", {
							error = if type(Result) == "string" then Result else tostring(Result)
						})
					end
				end,
				close = function()
					-- upvalues: config (copy), closeWindow (upval), finish (upval)
					if config.state == "open" then
						closeWindow()
					end
					finish(config, false)
				end,
				state = function()
					-- upvalues: config (copy)
					return config.state
				end
			}
		end,
		onAnyMessage = function(p2)
			-- upvalues: Count (ref), t (copy), connectEngine (copy), Callback2 (ref)
			Count += 1
			local Count1: number = Count
			t[Count1] = p2
			connectEngine()
			
			return function()
				-- upvalues: t (upval), Count1 (copy), Callback2 (upval)
				t[Count1] = nil
				Callback2()
			end
		end,
		status = function()
			-- upvalues: config (ref)
			return config
		end
	}
end