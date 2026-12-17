--!strict
-- Client bootstrap. Requires every ModuleScript in Controllers, calls Init() on all of them
-- (no yielding), then Start() on all (each in its own thread).

type Controller = {
	Init: (() -> ())?,
	Start: (() -> ())?,
}

local controllersFolder = script:WaitForChild("Controllers")

local controllers: { { name: string, module: Controller } } = {}
for _, child in controllersFolder:GetChildren() do
	if child:IsA("ModuleScript") then
		local ok, result = pcall(require, child)
		if ok then
			table.insert(controllers, { name = child.Name, module = result :: Controller })
		else
			warn(`[Client] failed to load {child.Name}: {result}`)
		end
	end
end
table.sort(controllers, function(a, b)
	return a.name < b.name
end)

for _, entry in controllers do
	local init = entry.module.Init
	if init then
		local ok, err = pcall(init)
		if not ok then
			warn(`[Client] {entry.name}.Init failed: {err}`)
		end
	end
end

for _, entry in controllers do
	local start = entry.module.Start
	if start then
		task.spawn(function()
			local ok, err = pcall(start)
			if not ok then
				warn(`[Client] {entry.name}.Start failed: {err}`)
			end
		end)
	end
end

print(`[Client] started {#controllers} controllers`)
