-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.0ms ]]

local CoreGui = game:GetService("CoreGui")
local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local Parent = AccountUpgrade.Parent
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local Map = {
	[require(AccountUpgrade.AccountUpgradeFlow).Pioneer] = {
		canDismiss = true,
		getView = function()
			return (require(script.Parent.AccountUpgradePromptApp))
		end
	}
}
local ScreenGui = nil
local Root = nil

local function isCurrentHost(p1, p2): boolean
	-- upvalues: Root (ref), ScreenGui (ref)
	return Root == p1 and ScreenGui == p2
end

local function cleanupHost(Root1, ScreenGui1)
	-- upvalues: Root (ref), ScreenGui (ref)
	if Root ~= Root1 or ScreenGui ~= ScreenGui1 then return end
	Root = nil
	ScreenGui = nil
	
	if Root1 then
		pcall(function()
			-- upvalues: Root1 (copy)
			Root1:unmount()
		end)
	end
	if ScreenGui1 then
		ScreenGui1:Destroy()
	end
end

local Module = {
	unmount = function()
		-- upvalues: cleanupHost (copy), Root (ref), ScreenGui (ref)
		cleanupHost(Root, ScreenGui)
	end
}

local function completeAfterCurrentEvent(p1, p2, p3, p4)
	-- upvalues: Root (ref), ScreenGui (ref), cleanupHost (copy)
	task.defer(function()
		-- upvalues: p1 (copy), p2 (copy), Root (upval), ScreenGui (upval), cleanupHost (upval), p3 (copy), p4 (copy)
		if Root ~= p1 or ScreenGui ~= p2 then return end
		cleanupHost(p1, p2)
		
		if p3 then
			p3(p4)
		end
	end)
end

local function isMounted(): boolean --[[ Line: 122 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Root (ref), ScreenGui (ref), CoreGui (copy)
	return Root ~= nil and (ScreenGui ~= nil and ScreenGui.Parent == CoreGui)
end

local function unmountStaleHost() --[[ Line: 126 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Root (ref), ScreenGui (ref), CoreGui (copy), Module (copy)
	if Root ~= nil and (Root == nil or (ScreenGui == nil or ScreenGui.Parent ~= CoreGui)) then
		Module.unmount()
	end
end

function Module.mount(p1): string
	-- upvalues: Root (ref), ScreenGui (ref), CoreGui (copy), Module (copy), Map (copy), ReactRobloxModule (copy), cleanupHost (copy), ReactModule (copy), unmountStaleHost (copy), isMounted (copy)
	unmountStaleHost()
	if isMounted() then
		return "already_mounted"
	end
	local Entry = Map[p1.flow]
	
	if Entry == nil then
		return "unsupported_flow"
	end
	local ScreenGui1 = Instance.new("ScreenGui")
	ScreenGui = ScreenGui1
	local v1 = nil
	local Success, Result = pcall(function()
		-- upvalues: ScreenGui1 (copy), CoreGui (upval), ReactRobloxModule (upval), v1 (ref), Root (upval), p1 (copy), ScreenGui (upval), cleanupHost (upval), Entry (copy), ReactModule (upval)
		ScreenGui1.Name = "InExperienceAccountUpgradePrompt"
		ScreenGui1.AutoLocalize = false
		ScreenGui1.DisplayOrder = 6
		ScreenGui1.IgnoreGuiInset = true
		ScreenGui1.ResetOnSpawn = false
		ScreenGui1.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		ScreenGui1.Parent = CoreGui
		local Root1 = ReactRobloxModule.createRoot(ScreenGui1)
		v1 = Root1
		Root = Root1
		local Flag = false
		
		local function _(p2)
			-- upvalues: Flag (ref), Root1 (copy), ScreenGui1 (upval), p1 (upval), Root (upval), ScreenGui (upval), cleanupHost (upval)
			if not Flag then
				Flag = true
				local OnComplete = p1.onComplete
				task.defer(function()
					-- upvalues: Root1 (copy), ScreenGui1 (copy), Root (upval), ScreenGui (upval), cleanupHost (upval), OnComplete (copy), p2 (copy)
					if Root ~= Root1 or ScreenGui ~= ScreenGui1 then return end
					cleanupHost(Root1, ScreenGui1)
					
					if OnComplete then
						OnComplete(p2)
					end
				end)
			end
		end
		
		local function OnComplete(Result)
			-- upvalues: Flag (ref), Root1 (copy), ScreenGui1 (upval), p1 (upval), Root (upval), ScreenGui (upval), cleanupHost (upval)
			local Data = { reason = "success", result = Result }
			
			if not Flag then
				Flag = true
				local OnComplete = p1.onComplete
				task.defer(function()
					-- upvalues: Root1 (copy), ScreenGui1 (copy), Root (upval), ScreenGui (upval), cleanupHost (upval), OnComplete (copy), Data (copy)
					if Root ~= Root1 or ScreenGui ~= ScreenGui1 then return end
					cleanupHost(Root1, ScreenGui1)
					
					if OnComplete then
						OnComplete(Data)
					end
				end)
			end
		end
		
		Root1:render(if Entry.canDismiss then ReactModule.createElement(Entry.getView(), {
			flow = p1.flow,
			onDismiss = function()
				-- upvalues: Flag (ref), Root1 (copy), ScreenGui1 (upval), p1 (upval), Root (upval), ScreenGui (upval), cleanupHost (upval)
				local Config = { reason = "user_closed" }
				
				if not Flag then
					Flag = true
					local OnCompleteFunction = p1.onComplete
					task.defer(function()
						-- upvalues: Root1 (copy), ScreenGui1 (copy), Root (upval), ScreenGui (upval), cleanupHost (upval), OnCompleteFunction (copy), Config (copy)
						if Root ~= Root1 or ScreenGui ~= ScreenGui1 then return end
						cleanupHost(Root1, ScreenGui1)
						
						if OnCompleteFunction then
							OnCompleteFunction(Config)
						end
					end)
				end
			end,
			onComplete = OnComplete
		}) else ReactModule.createElement(Entry.getView(), { flow = p1.flow, onComplete = OnComplete }))
	end)
	
	if not Success then
		cleanupHost(v1, ScreenGui1)
		error(Result, 0)
	end
	return "mounted"
end

return Module