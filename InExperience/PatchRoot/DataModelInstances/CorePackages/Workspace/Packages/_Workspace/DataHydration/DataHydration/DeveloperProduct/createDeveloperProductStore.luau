-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local _ = require(Parent.HttpClient)
local PromiseModule = require(Parent.Promise)
local CreateSingleEntityResolverModule = require(DataHydration.createSingleEntityResolver)
local FetchDeveloperProductModule = require(script.Parent.fetchDeveloperProduct)
local _ = require(script.Parent.DeveloperProductStoreTypes)

return function(p1)
	-- upvalues: CreateSingleEntityResolverModule (copy), FetchDeveloperProductModule (copy), PromiseModule (copy)
	local p2 = p1 or {}
	local Data = { network = p2.network, baseUrl = p2.baseUrl }
	local SingleEntityResolverModule = CreateSingleEntityResolverModule(function(p3)
		-- upvalues: FetchDeveloperProductModule (upval), Data (copy)
		return FetchDeveloperProductModule.list(p3, Data)
	end)
	
	local function imageVerificationError(Product, p3)
		return {
			errorMessage = ("Developer product %s was created, but its uploaded image could not be verified because %s. Do not create another product; inspect the existing product before retrying."):format(tostring(Product.productId), p3),
			product = Product
		}
	end
	
	local function readBackMutation(p3, Product, IconImageAssetId, p4)
		-- upvalues: FetchDeveloperProductModule (upval), Data (copy), SingleEntityResolverModule (copy), PromiseModule (upval)
		local GetResult = FetchDeveloperProductModule.get(p3, Product.productId, Data)
		
		return (if IconImageAssetId == nil then GetResult:catch(function()
			-- upvalues: p4 (copy), SingleEntityResolverModule (upval), p3 (copy), PromiseModule (upval), Product (copy)
			if p4 then
				SingleEntityResolverModule.fetch(p3)
				
				return PromiseModule.reject({
					errorMessage = "The developer product update may have saved, but its text could not be verified because the follow-up read failed. List the product before retrying.",
					outcome = "unverified",
					product = { productId = Product.productId }
				})
			else
				return Product
			end
		end) else GetResult:catch(function()
			-- upvalues: PromiseModule (upval), Product (copy)
			return PromiseModule.reject({
				errorMessage = ("Developer product %s was created, but its uploaded image could not be verified because %s. Do not create another product; inspect the existing product before retrying."):format(tostring(Product.productId), "the product could not be read back"),
				product = Product
			})
		end)):andThen(function(Result)
			-- upvalues: SingleEntityResolverModule (upval), p3 (copy), IconImageAssetId (copy), PromiseModule (upval), Product (copy)
			SingleEntityResolverModule.fetch(p3)
			
			if IconImageAssetId == nil or Result.iconImageAssetId == IconImageAssetId then
				return Result
			else
				return PromiseModule.reject({
					errorMessage = ("Developer product %s was created, but its uploaded image could not be verified because %s. Do not create another product; inspect the existing product before retrying."):format(tostring(Product.productId), "the stored icon did not match the returned icon"),
					product = Product
				})
			end
		end)
	end
	
	return {
		getProducts = SingleEntityResolverModule.get,
		fetchProducts = SingleEntityResolverModule.fetch,
		getAndFetchProducts = SingleEntityResolverModule.getAndFetch,
		getAccountResetGeneration = SingleEntityResolverModule.getAccountResetGeneration,
		list = function(p3)
			-- upvalues: FetchDeveloperProductModule (upval), Data (copy), SingleEntityResolverModule (copy)
			return FetchDeveloperProductModule.list(p3, Data):andThen(function(Result)
				-- upvalues: SingleEntityResolverModule (upval), p3 (copy)
				SingleEntityResolverModule.update(p3, Result)
				
				return Result
			end)
		end,
		get = function(p3, ProductId)
			-- upvalues: FetchDeveloperProductModule (upval), Data (copy)
			return FetchDeveloperProductModule.get(p3, ProductId, Data)
		end,
		create = function(p3, p4)
			-- upvalues: FetchDeveloperProductModule (upval), Data (copy), PromiseModule (upval), readBackMutation (copy)
			return FetchDeveloperProductModule.create(p3, p4, Data):andThen(function(Result)
				-- upvalues: p4 (copy), PromiseModule (upval), readBackMutation (upval), p3 (copy)
				if p4.imageFile == nil or Result.iconImageAssetId ~= nil then
					return readBackMutation(p3, Result, if p4.imageFile == nil then nil else Result.iconImageAssetId)
				else
					return PromiseModule.reject({
						errorMessage = ("Developer product %s was created, but its uploaded image could not be verified because %s. Do not create another product; inspect the existing product before retrying."):format(tostring(Result.productId), "the API did not return an image asset ID"),
						product = Result
					})
				end
			end)
		end,
		update = function(p3, p4, p5, p6)
			-- upvalues: FetchDeveloperProductModule (upval), Data (copy), readBackMutation (copy)
			return FetchDeveloperProductModule.update(p3, p4, p5, Data):andThen(function(Result)
				-- upvalues: readBackMutation (upval), p3 (copy), p6 (copy)
				return readBackMutation(p3, Result, nil, p6)
			end)
		end,
		activate = function(p3, p4)
			-- upvalues: FetchDeveloperProductModule (upval), Data (copy), readBackMutation (copy)
			return FetchDeveloperProductModule.activate(p3, p4, Data):andThen(function(Result)
				-- upvalues: readBackMutation (upval), p3 (copy)
				return readBackMutation(p3, Result)
			end)
		end,
		deactivate = function(p3, p4)
			-- upvalues: FetchDeveloperProductModule (upval), Data (copy), readBackMutation (copy)
			return FetchDeveloperProductModule.deactivate(p3, p4, Data):andThen(function(Result)
				-- upvalues: readBackMutation (upval), p3 (copy)
				return readBackMutation(p3, Result)
			end)
		end,
		clear = function()
			-- upvalues: SingleEntityResolverModule (copy)
			SingleEntityResolverModule.clear()
		end,
		dispose = function()
			-- upvalues: SingleEntityResolverModule (copy)
			SingleEntityResolverModule.dispose()
		end
	}
end