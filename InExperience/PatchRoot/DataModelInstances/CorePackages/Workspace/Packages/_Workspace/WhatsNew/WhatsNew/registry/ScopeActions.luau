-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.3ms ]]

local WhatsNew = script:FindFirstAncestor("WhatsNew")
local Parent = WhatsNew.Parent
local FFlagWhatsNewCompleteOnOpenActionModule = require(WhatsNew.Flags.FFlagWhatsNewCompleteOnOpenAction)
local SignalsModule = require(Parent.Signals)
local _ = require(WhatsNew.Types)

local function assertValidKey(CloseActionKey) --[[ Line: 40 | Recovered 4 calls inlined by the compiler ]]
	assert(CloseActionKey ~= "", "scope action key must be a non-empty string")
end

return {
	createScopeActions = function(List)
		-- upvalues: SignalsModule (copy), assertValidKey (copy)
		local Config = {
			_actions = {},
			_openStateBindings = {},
			_openStateDisposers = {}
		}
		
		if List ~= nil then
			for i, Value in List do
				assertValidKey(i)
				Config._actions[i] = Value
			end
		end
		local Methods = {
			register = function(_, p1, p2)
				-- upvalues: Config (copy), assertValidKey (upval)
				assertValidKey(p1)
				assert(Config._actions[p1] == nil, `scope action already registered: {p1}`)
				Config._actions[p1] = p2
			end,
			has = function(_, p1): boolean
				-- upvalues: Config (copy)
				return Config._actions[p1] ~= nil
			end,
			invoke = function(_, p1)
				-- upvalues: Config (copy)
				local Action: () -> () = Config._actions[p1]
				assert(Action ~= nil, `unknown scope action key: {p1}`)
				Action()
			end,
			getRegisteredKeys = function(_)
				-- upvalues: Config (copy)
				local List = {}
				
				for Action in Config._actions do
					table.insert(List, Action)
				end
				table.sort(List)
				
				return List
			end,
			toMap = function(_)
				-- upvalues: Config (copy)
				return (table.clone(Config._actions))
			end,
			bindOpenState = function(_, p1)
				-- upvalues: Config (copy), assertValidKey (upval)
				assertValidKey(p1.openActionKey)
				assertValidKey(p1.closeActionKey)
				assert(p1.getIsOpen ~= nil, "bindOpenState requires getIsOpen")
				assert(Config._actions[p1.openActionKey] ~= nil, `bindOpenState openActionKey not registered: {p1.openActionKey}`)
				assert(Config._actions[p1.closeActionKey] ~= nil, `bindOpenState closeActionKey not registered: {p1.closeActionKey}`)
				
				for _, OpenStateBinding in Config._openStateBindings do
					assert(OpenStateBinding.openActionKey ~= p1.openActionKey, `open state already bound for openActionKey: {p1.openActionKey}`)
					assert(OpenStateBinding.closeActionKey ~= p1.closeActionKey, `open state already bound for closeActionKey: {p1.closeActionKey}`)
				end
				table.insert(Config._openStateBindings, p1)
			end,
			stopOpenStateWiring = function(_)
				-- upvalues: Config (copy)
				for _, OpenStateDisposer in Config._openStateDisposers do
					OpenStateDisposer()
				end
				table.clear(Config._openStateDisposers)
			end
		}
		
		function Methods:startOpenStateWiring(p2)
			-- upvalues: Methods (copy), Config (copy), SignalsModule (upval)
			Methods:stopOpenStateWiring()
			
			for _, OpenStateBinding in Config._openStateBindings do
				table.insert(Config._openStateDisposers, (SignalsModule.createEffect(function(p3)
					-- upvalues: OpenStateBinding (copy), p2 (copy)
					local IsOpen = OpenStateBinding.getIsOpen(p3)
					p2.getRuntimeStateSignal(p3)
					
					if IsOpen then
						p2.notifyScopeOpened(OpenStateBinding.openActionKey)
					else
						p2.notifyScopeClosed(OpenStateBinding.closeActionKey)
					end
				end)))
			end
		end
		
		return Methods
	end,
	collectRegistryActionKeys = function(p2)
		-- upvalues: FFlagWhatsNewCompleteOnOpenActionModule (copy)
		local T = {}
		local List = {}
		
		local function addKey(CloseActionKey) --[[ Line: 150 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: T (copy), List (copy)
			if CloseActionKey ~= nil and CloseActionKey ~= "" and not T[CloseActionKey] then
				T[CloseActionKey] = true
				table.insert(List, CloseActionKey)
			end
		end
		
		for _, ScopeTour in p2.scopeTours do
			local OpenActionKey = ScopeTour.openActionKey
			addKey(OpenActionKey)
			local CloseActionKey = ScopeTour.closeActionKey
			addKey(CloseActionKey)
		end
		if FFlagWhatsNewCompleteOnOpenActionModule then
			for _, Value in p2.whatsNew do
				local CompleteOnOpenActionKey = Value.completeOnOpenActionKey
				
				if CompleteOnOpenActionKey ~= nil and CompleteOnOpenActionKey ~= "" and not T[CompleteOnOpenActionKey] then
					T[CompleteOnOpenActionKey] = true
					table.insert(List, CompleteOnOpenActionKey)
				end
			end
			for _, Value1 in p2.onboarding do
				local CompleteOnOpenActionKey = Value1.completeOnOpenActionKey
				
				if CompleteOnOpenActionKey ~= nil and CompleteOnOpenActionKey ~= "" and not T[CompleteOnOpenActionKey] then
					T[CompleteOnOpenActionKey] = true
					table.insert(List, CompleteOnOpenActionKey)
				end
			end
		end
		table.sort(List)
		
		return List
	end
}