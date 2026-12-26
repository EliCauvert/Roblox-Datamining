-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(script.Parent["ReactRobloxHostTypes.roblox"])
local _ = require(Parent.ReactReconciler)
local SharedModule = require(Parent.Shared)
local ReactWorkTags = nil
local HostComponent = nil
local HostComponent1 = nil
local HostComponent2 = nil
local HostComponent3 = nil
local GetParentSuspenseInstance = nil
local InvariantFunction = SharedModule.invariant
local T = {}
local T1 = {}
local T2 = {}
local Segment = string.sub(tostring(math.random()), 3)
local Text = "__reactFiber$" .. Segment
local Text1 = "__reactContainer$" .. Segment

return {
	precacheFiberNode = function(p1, Key)
		-- upvalues: T1 (copy)
		T1[Key] = p1
	end,
	uncacheFiberNode = function(Key)
		-- upvalues: T1 (copy), T2 (copy)
		T1[Key] = nil
		T2[Key] = nil
	end,
	markContainerAsRoot = function(p1, Key)
		-- upvalues: T (copy)
		T[Key] = p1
	end,
	unmarkContainerAsRoot = function(Key)
		-- upvalues: T (copy)
		T[Key] = nil
	end,
	isContainerMarkedAsRoot = function(p1): boolean
		-- upvalues: T (copy)
		return not not T[p1]
	end,
	getClosestInstanceFromNode = function(Parent)
		-- upvalues: T1 (copy), GetParentSuspenseInstance (ref)
		local Entry = T1[Parent]
		
		if Entry then
			return Entry
		end
		local Parent1 = Parent.Parent
		local Entry1 = nil
		while Parent1 do
			Entry1 = T1[Parent1]
			
			if not Entry1 then
				Parent = Parent1
				Parent1 = Parent.Parent
				continue
			end
			local Alternate = Entry1.alternate
			
			if Entry1.child ~= nil or Alternate ~= nil and Alternate.child ~= nil then
				if GetParentSuspenseInstance == nil then
					GetParentSuspenseInstance = require(script.Parent.ReactRobloxHostConfig).getParentSuspenseInstance
				end
				local ParentSuspenseInstance = GetParentSuspenseInstance(Parent)
				local Entry2 = nil
				while ParentSuspenseInstance ~= nil do
					Entry2 = T1[ParentSuspenseInstance]
					
					if Entry2 then
						return Entry2
					end
					ParentSuspenseInstance = GetParentSuspenseInstance(ParentSuspenseInstance)
				end
			end
			return Entry1
		end
		return nil
	end,
	getInstanceFromNode = function(p1)
		-- upvalues: ReactWorkTags (ref), HostComponent (ref), SharedModule (copy), HostComponent1 (ref), HostComponent2 (ref), HostComponent3 (ref), T1 (copy), T (copy), Text (copy), Text1 (copy)
		if ReactWorkTags == nil then
			ReactWorkTags = require(script.Parent.Parent["ReactReconciler.roblox"]).ReactWorkTags
			HostComponent = ReactWorkTags.HostComponent
			
			if SharedModule.ReactFeatureFlags.fixGetInstanceFromNode then
				HostComponent1 = ReactWorkTags.HostText
				HostComponent2 = ReactWorkTags.HostRoot
				HostComponent3 = ReactWorkTags.SuspenseComponent
			else
				HostComponent1 = ReactWorkTags.HostComponent
				HostComponent2 = ReactWorkTags.HostComponent
				HostComponent3 = ReactWorkTags.HostComponent
			end
		end
		local Entry = if SharedModule.ReactFeatureFlags.fixGetInstanceFromNode then T1[p1] or T[p1] else p1[Text] or p1[Text1]
		
		return if Entry and (Entry.tag == HostComponent or Entry.tag == HostComponent1 or Entry.tag == HostComponent3 or Entry.tag == HostComponent2) then Entry else nil
	end,
	getNodeFromInstance = function(p1)
		-- upvalues: HostComponent (ref), HostComponent1 (ref), InvariantFunction (copy)
		if p1.tag == HostComponent or p1.tag == HostComponent1 then
			return p1.stateNode
		else
			InvariantFunction(false, "getNodeFromInstance: Invalid argument.")
			error("getNodeFromInstance: Invalid argument.")
		end
	end,
	getFiberCurrentPropsFromNode = function(p1)
		-- upvalues: T2 (copy)
		return T2[p1]
	end,
	updateFiberProps = function(Key, p1)
		-- upvalues: T2 (copy)
		T2[Key] = p1
	end
}