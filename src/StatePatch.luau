--!strict
-- Standalone portfolio sample: copy-on-write state patching.

local StatePatch = {}

type Path = { string | number }
type SetOperation = { path: Path, value: any }
type DeleteOperation = { path: Path }
type Patch = { set: { SetOperation }?, delete: { DeleteOperation }? }

local function copyTree(value: any): any
	if type(value) ~= "table" then
		return value
	end
	local result = {}
	for key, child in value do
		result[key] = copyTree(child)
	end
	return result
end

local function assertPath(path: Path)
	assert(#path > 0, "patch paths must contain at least one key")
end

function StatePatch.apply(previous: { [any]: any }?, patch: Patch?): { [any]: any }
	local result = table.clone(previous or {})
	local owned = { [result] = true }

	local function writableChild(parent: { [any]: any }, key: any): { [any]: any }
		local child = parent[key]
		if type(child) ~= "table" then
			child = {}
		elseif not owned[child] then
			child = table.clone(child)
		end
		owned[child] = true
		parent[key] = child
		return child
	end

	for _, operation in (patch and patch.set) or {} do
		assertPath(operation.path)
		local node = result
		for index = 1, #operation.path - 1 do
			node = writableChild(node, operation.path[index])
		end
		node[operation.path[#operation.path]] = copyTree(operation.value)
	end

	for _, operation in (patch and patch.delete) or {} do
		assertPath(operation.path)
		local node = result
		for index = 1, #operation.path - 1 do
			node = writableChild(node, operation.path[index])
		end
		node[operation.path[#operation.path]] = nil
	end

	return result
end

return StatePatch

