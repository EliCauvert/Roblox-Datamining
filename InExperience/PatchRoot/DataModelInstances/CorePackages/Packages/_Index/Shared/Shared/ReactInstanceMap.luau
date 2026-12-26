-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local Parent = script.Parent.Parent
local ReactGlobalsModule = require(Parent.ReactGlobals)
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Error1 = LuauPolyfillModule.Error
local InspectFunction = LuauPolyfillModule.util.inspect
local GetComponentNameModule = require(script.Parent.getComponentName)
local Dev = ReactGlobalsModule.__DEV__
local v1 = require(Parent.SafeFlags).createGetFFlag("ReactInstanceMapDisableErrorChecking")()

local function isValidFiber(Return): boolean --[[ Line: 43 | Recovered 1 call inlined by the compiler ]]
	return Return.tag ~= nil and (Return.subtreeFlags ~= nil and (Return.lanes ~= nil and Return.childLanes ~= nil))
end

local Module = {
	remove = function(p1)
		p1._reactInternals = nil
	end
}

if v1 and not Dev then
	function Module.get(p1)
		return p1._reactInternals
	end
else
	function Module.get(p1)
		-- upvalues: Error1 (copy), GetComponentNameModule (copy), InspectFunction (copy)
		local ReactInternals = p1._reactInternals
		
		if ReactInternals.tag == nil or (ReactInternals.subtreeFlags == nil or (ReactInternals.lanes == nil or ReactInternals.childLanes == nil)) then
			error(Error1.new("invalid fiber in " .. (GetComponentNameModule(p1) or "UNNAMED Component") .. " during get from ReactInstanceMap! " .. InspectFunction(ReactInternals)))
			
			return ReactInternals
		end
		if ReactInternals.alternate ~= nil then
			local Alternate = ReactInternals.alternate
			
			if Alternate.tag == nil or (Alternate.subtreeFlags == nil or (Alternate.lanes == nil or Alternate.childLanes == nil)) then
				error(Error1.new("invalid alternate fiber (" .. (GetComponentNameModule(p1) or "UNNAMED alternate") .. ") in " .. (GetComponentNameModule(p1) or "UNNAMED Component") .. " during get from ReactInstanceMap! " .. InspectFunction(ReactInternals.alternate)))
			end
		end
		return ReactInternals
	end
end
function Module.has(p1): boolean
	return p1._reactInternals ~= nil
end

if v1 and not Dev then
	function Module.set(p1, _reactInternals)
		p1._reactInternals = _reactInternals
	end
	
	return Module
else
	function Module.set(p1, Return)
		-- upvalues: GetComponentNameModule (copy), InspectFunction (copy), Error1 (copy), isValidFiber (copy)
		local Return1 = Return
		while Return1 ~= nil do
			if isValidFiber(Return1) then
				if Return1.alternate ~= nil then
					local Alternate = Return1.alternate
					
					if Alternate.tag == nil or (Alternate.subtreeFlags == nil or (Alternate.lanes == nil or Alternate.childLanes == nil)) then
						local Text = "invalid alternate fiber (" .. (GetComponentNameModule(p1) or "UNNAMED alternate") .. ") in " .. (GetComponentNameModule(p1) or "UNNAMED Component") .. " being set in ReactInstanceMap! " .. InspectFunction(Return1.alternate) .. "\n"
						
						if Return ~= Return1 then
							Text ..= " (from original fiber " .. GetComponentNameModule(p1) or "UNNAMED Component" .. ")"
						end
						error(Error1.new(Text))
					end
				end
			else
				local Text = "invalid fiber in " .. (GetComponentNameModule(p1) or "UNNAMED Component") .. " being set in ReactInstanceMap! " .. InspectFunction(Return1) .. "\n"
				
				if Return ~= Return1 then
					Text ..= " (from original fiber " .. GetComponentNameModule(p1) or "UNNAMED Component" .. ")"
				end
				error(Error1.new(Text))
			end
			Return1 = Return1.return_
		end
		p1._reactInternals = Return
	end
	
	return Module
end