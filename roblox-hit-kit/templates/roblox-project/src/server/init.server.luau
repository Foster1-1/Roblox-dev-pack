--!strict
-- Server bootstrap. Requires every ModuleScript in Services, calls Init() on all of them
-- (no yielding, no calls into other services), then Start() on all (each in its own thread).
-- Add a service by dropping a module into src/server/Services/.

type Service = {
	Init: (() -> ())?,
	Start: (() -> ())?,
}

local servicesFolder = script:WaitForChild("Services")

local services: { { name: string, module: Service } } = {}
for _, child in servicesFolder:GetChildren() do
	if child:IsA("ModuleScript") then
		local ok, result = pcall(require, child)
		if ok then
			table.insert(services, { name = child.Name, module = result :: Service })
		else
			warn(`[Server] failed to load {child.Name}: {result}`)
		end
	end
end
table.sort(services, function(a, b)
	return a.name < b.name
end)

for _, entry in services do
	local init = entry.module.Init
	if init then
		local ok, err = pcall(init)
		if not ok then
			warn(`[Server] {entry.name}.Init failed: {err}`)
		end
	end
end

for _, entry in services do
	local start = entry.module.Start
	if start then
		task.spawn(function()
			local ok, err = pcall(start)
			if not ok then
				warn(`[Server] {entry.name}.Start failed: {err}`)
			end
		end)
	end
end

print(`[Server] started {#services} services`)
