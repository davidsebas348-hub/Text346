--// SERVICIOS
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer

--// TOOL
local tool = Instance.new("Tool")
tool.Name = " Break"
tool.RequiresHandle = true

tool.TextureId = "rbxassetid://78582937161794"

--// HANDLE
local handle = Instance.new("Part")
handle.Name = "Handle"
handle.Size = Vector3.new(4,1,2)
handle.Transparency = 1
handle.Material = Enum.Material.Plastic
handle.Color = Color3.new(0.6392,0.6352,0.6470)
handle.CanCollide = false
handle.Parent = tool

--// FUNCION CREAR PARTE
local function createPart(data)
	local part = Instance.new("Part")
	part.Name = data.Name
	
	-- 🔥 CAMBIO: ahora es círculo
	part.Shape = Enum.PartType.Cylinder
	
	part.Size = Vector3.new(unpack(data.Size))
	part.Color = Color3.new(unpack(data.Color))
	part.Material = Enum.Material.Plastic
	part.Transparency = data.Transparency
	part.CanCollide = data.CanCollide
	part.Parent = tool

	-- CFrame RELATIVO
	local cf = CFrame.new(unpack(data.CFrame))
	part.CFrame = handle.CFrame * cf

	-- DECALS
	for _,d in pairs(data.Decals) do
		local decal = Instance.new("Decal")
		decal.Texture = d.Texture
		decal.Transparency = d.Transparency
		
		local faceName = d.Face:match("Enum.NormalId.(%w+)")
		if faceName then
			decal.Face = Enum.NormalId[faceName]
		end
		
		decal.Parent = part
	end

	-- WELD
	local weld = Instance.new("WeldConstraint")
	weld.Part0 = handle
	weld.Part1 = part
	weld.Parent = part
end

--// TUS PARTES
local partsData = {
	{
		Name="Part",
		Size={0.19999992847442628,2,2},
		Color={0.9725490212440491,0.9725490212440491,0.9725490212440491},
		Material="Enum.Material.Plastic",
		Transparency=0,
		CanCollide=true,
		CFrame={0.32439422607421877,0.30001020431518557,-0.9533720016479492,-0.9659295082092285,1.253216197483198e-9,0.2588047683238983,4.439463796579446e-10,0.9999998807907105,1.525560677784199e-9,-0.2588048279285431,-2.2839665714258219e-9,-0.9659297466278076},
		Decals={
			{
				Texture="rbxassetid://102670286296934",
				Face="Enum.NormalId.Right",
				Transparency=0
			}
		}
	},
	{
		Name="Part",
		Size={0.4999999403953552,0.09999996423721314,0.09999990463256836},
		Color={0.10588235408067703,0.16470588743686677,0.2078431397676468},
		Material="Enum.Material.Plastic",
		Transparency=0,
		CanCollide=true,
		CFrame={0.11479949951171875,0.3007161617279053,-0.7507133483886719,-0.2588643729686737,1.253216197483198e-9,-0.9659135341644287,-2.4463593373269534e-9,0.9999998807907105,3.146076177351631e-10,0.9659136533737183,-2.2839665714258219e-9,-0.2588644027709961},
		Decals={}
	},
	{
		Name="Part",
		Size={0.6515439748764038,0.09999996423721314,0.09999990463256836},
		Color={0.10588235408067703,0.16470588743686677,0.2078431397676468},
		Material="Enum.Material.Plastic",
		Transparency=0,
		CanCollide=true,
		CFrame={0.17596817016601563,0.5742714405059815,-0.9789886474609375,1.253216197483198e-9,0.2588047683238983,-0.9659295082092285,0.9999998807907105,1.525560677784199e-9,4.439463796579446e-10,-2.2839665714258219e-9,-0.9659297466278076,-0.2588048279285431},
		Decals={}
	}
}

--// CREAR PARTES
for _,p in pairs(partsData) do
	createPart(p)
end

--// DAR TOOL
tool.Parent = player:WaitForChild("Backpack")

-- activar remote si activamos al fake tool

local COOLDOWN = 5
local debounce = false

local function setup(character)
	character.ChildAdded:Connect(function(child)
		if child:IsA("Tool") and child.Name == " Break" then
			
			child.Activated:Connect(function()
				
				if debounce then return end
				debounce = true
				
				local args = {
					[1] = "Break"
				}
				
				ReplicatedStorage:WaitForChild("ActivateGear"):FireServer(unpack(args))
				
				task.wait(COOLDOWN)
				debounce = false
			end)
			
		end
	end)
end

if player.Character then
	setup(player.Character)
end

player.CharacterAdded:Connect(setup)Connect(setup)
