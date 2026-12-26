-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script.Parent.Parent
local ReactGlobalsModule = require(Parent.ReactGlobals)
local Console = require(Parent.Shared).console
local T = {}

local function warnNoop(p1, Text)
	-- upvalues: ReactGlobalsModule (copy), T (copy), Console (copy)
	if ReactGlobalsModule.__DEV__ then
		local ComponentName = p1.__componentName or "ReactClass"
		local Text1 = ComponentName .. "." .. Text
		
		if T[Text1] then return end
		Console.error("Can't call %s on a component that is not yet mounted. This is a no-op, but it might indicate a bug in your application. Instead, assign to `self.state` directly with the desired state in the %s component's `init` method.", Text, ComponentName)
		T[Text1] = true
	end
end

return {
	isMounted = function(_): boolean
		return false
	end,
	enqueueForceUpdate = function(p1, _, _)
		-- upvalues: ReactGlobalsModule (copy), T (copy), Console (copy)
		if ReactGlobalsModule.__DEV__ then
			local ComponentName = p1.__componentName or "ReactClass"
			local Text = ComponentName .. "." .. "forceUpdate"
			
			if T[Text] then return end
			Console.error("Can't call %s on a component that is not yet mounted. This is a no-op, but it might indicate a bug in your application. Instead, assign to `self.state` directly with the desired state in the %s component's `init` method.", "forceUpdate", ComponentName)
			T[Text] = true
		end
	end,
	enqueueReplaceState = function(p1, _, _, _)
		-- upvalues: ReactGlobalsModule (copy), T (copy), Console (copy)
		if ReactGlobalsModule.__DEV__ then
			local ComponentName = p1.__componentName or "ReactClass"
			local Text = ComponentName .. "." .. "replaceState"
			
			if T[Text] then return end
			Console.error("Can't call %s on a component that is not yet mounted. This is a no-op, but it might indicate a bug in your application. Instead, assign to `self.state` directly with the desired state in the %s component's `init` method.", "replaceState", ComponentName)
			T[Text] = true
		end
	end,
	enqueueSetState = function(p1, _, _, _)
		-- upvalues: ReactGlobalsModule (copy), T (copy), Console (copy)
		if ReactGlobalsModule.__DEV__ then
			local ComponentName = p1.__componentName or "ReactClass"
			local Text = ComponentName .. "." .. "setState"
			
			if T[Text] then return end
			Console.error("Can't call %s on a component that is not yet mounted. This is a no-op, but it might indicate a bug in your application. Instead, assign to `self.state` directly with the desired state in the %s component's `init` method.", "setState", ComponentName)
			T[Text] = true
		end
	end
}