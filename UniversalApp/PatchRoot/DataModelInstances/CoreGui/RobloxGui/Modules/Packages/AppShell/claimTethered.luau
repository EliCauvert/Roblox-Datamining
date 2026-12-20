local NeverOpenKeyModule = require(script.Parent.neverOpenKey)
local ReportShellErrorModule = require(script.Parent.reportShellError)
local AppShellTetheredClaims = require(script:FindFirstAncestor("AppShell").Parent.Host.HostScope).declare("AppShell.tetheredClaims", function()
	return (setmetatable({}, { __mode = "k" }))
end)

local function claimKey(p1, Key)
	-- upvalues: AppShellTetheredClaims (copy), ReportShellErrorModule (copy)
	local GetResultEntry = AppShellTetheredClaims.get()[p1]
	
	if GetResultEntry == nil then
		GetResultEntry = {}
		AppShellTetheredClaims.get()[p1] = GetResultEntry
	end
	local v1 = (GetResultEntry[Key] or 0) + 1
	GetResultEntry[Key] = v1
	
	if v1 == 2 then
		ReportShellErrorModule(`claimTethered: key "{Key}" has two owners; keys must be per owner instance`, { source = "claimTethered", route = Key })
	end
	return function()
		-- upvalues: GetResultEntry (ref), Key (copy)
		local v2 = (GetResultEntry[Key] or 1) - 1
		GetResultEntry[Key] = if v2 > 0 then v2 else nil
	end
end

return function(p1, p2, Key, p3)
	-- upvalues: claimKey (copy), NeverOpenKeyModule (copy)
	local OnOpenChanged = if p3 then p3.onOpenChanged else nil
	local EntryKey = if p3 then p3.entryKey else nil
	local Flag = false
	local ClaimKeyResult = if p1 then claimKey(p1, Key) else nil
	local SetTetheredResult = nil
	local OpenKey = if p1 then p1.openKey else NeverOpenKeyModule.get()
	
	local function _(p4)
		-- upvalues: OnOpenChanged (copy)
		if OnOpenChanged then
			OnOpenChanged(p4)
		end
	end
	
	return {
		key = Key,
		isOpen = function(p4): boolean
			-- upvalues: OpenKey (copy), Key (copy)
			return OpenKey(p4) == Key
		end,
		toggle = function()
			-- upvalues: p1 (copy), Flag (ref), Key (copy), EntryKey (copy), OnOpenChanged (copy)
			if p1 == nil or Flag then return end
			local IsOpenKeyResultMatch = p1.openKey(false) == Key
			
			if not IsOpenKeyResultMatch and EntryKey ~= nil and p1.topKey(false) ~= EntryKey then return end
			p1.toggle(Key, {
				onBackClose = function()
					-- upvalues: OnOpenChanged (upval)
					if OnOpenChanged then
						OnOpenChanged(true)
					end
				end
			})
			
			if OnOpenChanged then
				OnOpenChanged(IsOpenKeyResultMatch)
			end
		end,
		close = function()
			-- upvalues: p1 (copy), Flag (ref), Key (copy), OnOpenChanged (copy)
			if p1 == nil or Flag then return end
			p1.close(Key)
			
			if OnOpenChanged then
				OnOpenChanged(true)
			end
		end,
		closeSilently = function()
			-- upvalues: p1 (copy), Flag (ref), Key (copy)
			if p1 ~= nil and not Flag then
				p1.close(Key)
				
				return
			end
		end,
		ref = function(p4)
			-- upvalues: SetTetheredResult (ref), p2 (copy), Flag (ref), Key (copy)
			local Callback: () -> () = SetTetheredResult
			SetTetheredResult = nil
			
			if Callback then
				Callback()
			end
			if p4 ~= nil and p2 ~= nil and not Flag then
				SetTetheredResult = p2.setTethered(Key, p4)
			end
		end
	}, function()
		-- upvalues: Flag (ref), ClaimKeyResult (copy), p1 (copy), Key (copy), SetTetheredResult (ref)
		if Flag then return end
		Flag = true
		
		if ClaimKeyResult then
			ClaimKeyResult()
		end
		if p1 then
			p1.close(Key)
		end
		local Callback: () -> () = SetTetheredResult
		SetTetheredResult = nil
		
		if Callback then
			Callback()
		end
	end
end