-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Parent = script.Parent.Parent
local ReactGlobalsModule = require(Parent.ReactGlobals)
local EnableAllocationTrims = require(Parent.Shared).ReactFeatureFlags.enableAllocationTrims
local ReactBindingRobloxModule = require(script.Parent["ReactBinding.roblox"])
local Module = {
	createRef = function()
		-- upvalues: ReactBindingRobloxModule (copy), ReactGlobalsModule (copy)
		local NewReactBindingRoblox, _ = ReactBindingRobloxModule.create(nil)
		local T = {}
		
		if ReactGlobalsModule.__DEV__ then
			NewReactBindingRoblox._source = debug.traceback("Ref created at:", 1)
		end
		setmetatable(T, {
			__index = function(_, p1)
				-- upvalues: NewReactBindingRoblox (copy)
				if p1 == "current" then
					return NewReactBindingRoblox:getValue()
				else
					return NewReactBindingRoblox[p1]
				end
			end,
			__newindex = function(_, Key, p1)
				-- upvalues: ReactBindingRobloxModule (upval), NewReactBindingRoblox (copy)
				if Key == "current" then
					ReactBindingRobloxModule.update(NewReactBindingRoblox, p1)
				end
				NewReactBindingRoblox[Key] = p1
			end,
			__tostring = function(_): string
				-- upvalues: NewReactBindingRoblox (copy)
				return string.format("Ref(%s)", (tostring(NewReactBindingRoblox:getValue())))
			end
		})
		
		return T
	end
}

local function refNewIndex(p1, Key, p2)
	-- upvalues: ReactBindingRobloxModule (copy)
	local Index = getmetatable(p1).__index
	Index[Key] = p2
	
	if Key == "current" then
		ReactBindingRobloxModule.update(Index, p2)
	end
end

local function refToString(p1): string
	return string.format("Ref(%s)", (tostring(getmetatable(p1).__index:getValue())))
end

local function createRefWithoutClosures()
	-- upvalues: ReactGlobalsModule (copy), ReactBindingRobloxModule (copy), refNewIndex (copy), refToString (copy)
	return (setmetatable({}, {
		__index = ReactBindingRobloxModule.createWithoutUpdater(nil, if ReactGlobalsModule.__DEV__ then debug.traceback("Ref created at:", 1) else nil),
		__newindex = refNewIndex,
		__tostring = refToString
	}))
end

if EnableAllocationTrims then
	Module.createRef = createRefWithoutClosures
end
return Module