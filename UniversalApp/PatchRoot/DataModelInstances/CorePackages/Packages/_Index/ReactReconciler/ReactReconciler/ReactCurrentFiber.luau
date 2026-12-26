-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script.Parent.Parent
local Dev = require(Parent.ReactGlobals).__DEV__
local _ = require(script.Parent.ReactInternalTypes)
local ReactSharedInternals = require(Parent.Shared).ReactSharedInternals
local GetStackByFiberInDevAndProdFunction = require(script.Parent.ReactFiberComponentStack).getStackByFiberInDevAndProd
local GetComponentNameFunction = require(Parent.Shared).getComponentName
local ReactDebugCurrentFrame = ReactSharedInternals.ReactDebugCurrentFrame
local Module = { current = nil, isRendering = false }

function Module.getCurrentFiberOwnerNameInDevOrNull()
	-- upvalues: Dev (copy), Module (copy), GetComponentNameFunction (copy)
	if Dev then
		if Module.current == nil then
			return nil
		end
		local DebugOwner = Module.current._debugOwner
		
		if DebugOwner then
			return GetComponentNameFunction(DebugOwner.type)
		end
	end
	return nil
end

local function getCurrentFiberStackInDev()
	-- upvalues: Dev (copy), Module (copy), GetStackByFiberInDevAndProdFunction (copy)
	if not Dev then
		return ""
	elseif Module.current == nil then
		return ""
	else
		return GetStackByFiberInDevAndProdFunction(Module.current)
	end
end

function Module.resetCurrentFiber()
	-- upvalues: Dev (copy), ReactDebugCurrentFrame (copy), Module (copy)
	if Dev then
		ReactDebugCurrentFrame.getCurrentStack = nil
		Module.current = nil
		Module.isRendering = false
	end
end

function Module.setCurrentFiber(Current)
	-- upvalues: Dev (copy), ReactDebugCurrentFrame (copy), getCurrentFiberStackInDev (copy), Module (copy)
	if Dev then
		ReactDebugCurrentFrame.getCurrentStack = getCurrentFiberStackInDev
		Module.current = Current
		Module.isRendering = false
	end
end

function Module.setIsRendering(IsRendering)
	-- upvalues: Dev (copy), Module (copy)
	if Dev then
		Module.isRendering = IsRendering
	end
end

function Module.getIsRendering()
	-- upvalues: Dev (copy), Module (copy)
	return if Dev then Module.isRendering else false
end

return Module