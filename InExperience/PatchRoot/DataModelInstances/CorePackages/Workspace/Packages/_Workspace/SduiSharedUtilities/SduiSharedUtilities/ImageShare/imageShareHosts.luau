local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local FFlagSduiImageShareLinkFallback = require(Parent.SharedFlags).FFlagSduiImageShareLinkFallback
local FFlagSduiImageShareFunnelTelemetry = require(Parent.SharedFlags).FFlagSduiImageShareFunnelTelemetry
local PromiseModule = require(Parent.Promise)
local ImageShareErrorModule = require(script.Parent.ImageShareError)
local ScreenshotInFlightModule = require(script.Parent.screenshotInFlight)
local t = {}
local Flag = false

return {
	isImageShareInProgress = function()
		-- upvalues: Flag (ref), ScreenshotInFlightModule (copy)
		return Flag or ScreenshotInFlightModule.isInFlight()
	end,
	registerHost = function(Key, Value)
		-- upvalues: t (copy)
		local Entry = t[Key]
		
		if Entry == nil then
			Entry = {}
			t[Key] = Entry
		end
		table.insert(Entry, Value)
		
		return function()
			-- upvalues: Entry (copy), Value (copy), t (upval), Key (copy)
			local FoundIndex: number? = table.find(Entry, Value)
			
			if FoundIndex ~= nil then
				table.remove(Entry, FoundIndex)
			end
			if #Entry == 0 and t[Key] == Entry then
				t[Key] = nil
			end
		end
	end,
	requestTemplateImage = function(p1, p2, p3)
		-- upvalues: Flag (ref), ScreenshotInFlightModule (copy), PromiseModule (copy), FFlagSduiImageShareLinkFallback (copy), FFlagSduiImageShareFunnelTelemetry (copy), ImageShareErrorModule (copy), t (copy)
		if Flag or ScreenshotInFlightModule.isInFlight() then
			return PromiseModule.reject(if FFlagSduiImageShareLinkFallback or FFlagSduiImageShareFunnelTelemetry then ImageShareErrorModule.new(ImageShareErrorModule.Reason.AlreadyInProgress, "An image share is already in progress") else "An image share is already in progress")
		end
		local Entry = t[p1]
		local Entry1 = if Entry == nil then nil else Entry[#Entry]
		
		if Entry1 == nil then
			local Message: string = `No PageEntryImageShare is mounted for {p1}`
			
			return PromiseModule.reject(if FFlagSduiImageShareLinkFallback or FFlagSduiImageShareFunnelTelemetry then ImageShareErrorModule.new(ImageShareErrorModule.Reason.NoHost, Message) else Message)
		end
		Flag = true
		local Result = nil
		local Success = nil
		
		if p3 == nil then
			Success, Result = pcall(Entry1, p2)
		else
			Success, Result = pcall(Entry1, p2, p3)
		end
		local Flag1 = false
		
		local function _()
			-- upvalues: Flag1 (ref), Flag (upval)
			if not Flag1 then
				Flag1 = true
				Flag = false
				
				return
			end
		end
		
		if Success and typeof(Result) == "table" and typeof(Result.andThen) == "function" then
			return PromiseModule.new(function(Callback1, Callback: (any) -> ())
				-- upvalues: Result (ref), PromiseModule (upval), Flag1 (ref), Flag (upval), FFlagSduiImageShareLinkFallback (upval), FFlagSduiImageShareFunnelTelemetry (upval), ImageShareErrorModule (upval)
				local Result1 = Result
				
				if typeof(Result1.getStatus) == "function" then
					local Success, Result2 = pcall(Result1.getStatus, Result1)
					
					if Success and Result2 == PromiseModule.Status.Cancelled then
						if not Flag1 then
							Flag1 = true
							Flag = false
						end
						Callback(if FFlagSduiImageShareLinkFallback or FFlagSduiImageShareFunnelTelemetry then ImageShareErrorModule.new(ImageShareErrorModule.Reason.Cancelled, "PageEntryImageShare was cancelled") else "PageEntryImageShare was cancelled")
						
						return
					end
				end
				local Success1, Result3 = pcall(Result1.andThen, Result1, function(p4)
					-- upvalues: Flag1 (upval), Flag (upval), Callback1 (copy)
					if not Flag1 then
						Flag1 = true
						Flag = false
					end
					Callback1(p4)
				end, function(p4)
					-- upvalues: Flag1 (upval), Flag (upval), Callback (copy)
					if not Flag1 then
						Flag1 = true
						Flag = false
					end
					Callback(p4)
				end)
				
				if Success1 then
					if typeof(Result3) == "table" then
						if typeof(Result3.catch) == "function" then
							pcall(Result3.catch, Result3, function() end)
						end
						if typeof(Result3.finally) == "function" then
							pcall(Result3.finally, Result3, function()
								-- upvalues: Flag1 (upval), Flag (upval), Callback (copy), FFlagSduiImageShareLinkFallback (upval), FFlagSduiImageShareFunnelTelemetry (upval), ImageShareErrorModule (upval)
								if not Flag1 then
									if not Flag1 then
										Flag1 = true
										Flag = false
									end
									Callback(if FFlagSduiImageShareLinkFallback or FFlagSduiImageShareFunnelTelemetry then ImageShareErrorModule.new(ImageShareErrorModule.Reason.Cancelled, "PageEntryImageShare was cancelled") else "PageEntryImageShare was cancelled")
								end
							end)
						end
					end
					return
				else
					if not Flag1 then
						Flag1 = true
						Flag = false
					end
					Callback(Result3)
				end
			end)
		end
		if not Flag1 then
			Flag1 = true
			Flag = false
		end
		return PromiseModule.reject(if Success then "PageEntryImageShare host did not return a promise" else Result)
	end
}