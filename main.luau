local Assets = game:GetDescendants()

for _, Asset in Assets do
    if Asset:IsA("SpecialMesh") then
        if not Asset.Parent:IsA("Model") and not Asset.Parent.Parent:IsA("Accessory") and Asset.Parent.Name ~= "Head" then
            Asset.TextureContent = Content.none
        end
    end

    if Asset.Name:lower():sub(-4) == "ball" or Asset.Parent.Name:lower():sub(-4) == "ball" then continue end
    pcall(function()
        Asset.Material = Enum.Material.SmoothPlastic

        Asset.Color = Color3.new(Asset.Color.R * 0.6, Asset.Color.G * 0.6, Asset.Color.B * 0.6)

        if not Asset:IsDescendantOf(game:GetService("Players").LocalPlayer.Character) and Asset:IsA("BasePart") then
            Asset.CustomPhysicalProperties = PhysicalProperties.new(0.9, 0.4, 0.1, 1, 1.5)
        end
    end)
end

game.DescendantAdded:Connect(function(Asset)
    if Asset:IsA("SpecialMesh") then
        Asset.TextureContent = Content.none
    end

    if Asset.Name:lower():sub(-4) == "ball" or Asset.Parent and Asset.Parent.Name:lower():sub(-4) == "ball" then return end

    pcall(function()
        Asset.Material = Enum.Material.SmoothPlastic

        Asset.Color = Color3.new(Asset.Color.R * 0.6, Asset.Color.G * 0.6, Asset.Color.B * 0.6)

        if not Asset:IsDescendantOf(game:GetService("Players").LocalPlayer.Character) and Asset:IsA("BasePart") then
            Asset.CustomPhysicalProperties = PhysicalProperties.new(0.9, 0.4, 0.1, 1, 1.5)
        end
    end)
end)

local freezecooldown = false

local function freeze()
    if freezecooldown then return end
    freezecooldown = true

    task.delay(2.5, function()
        freezecooldown = false
    end)

    local start = tick()

    while tick() - start < 1.5 do

    end
end

game:GetService("UserInputService").InputBegan:Connect(function(Input, GP)
    if GP then return end
    if Input.KeyCode ~= Enum.KeyCode.DPadRight then return end

    freeze()
end)

local anglecooldown = false

local function anglehigher(character)
    local Uniform = character:WaitForChild("Uniform", 15)

    if Uniform then
        local Towel = Uniform:FindFirstChild("Towel")

        if Towel then
            Towel.CustomPhysicalProperties = PhysicalProperties.new(2.8, 0.5, 0.05, 5, 2.5)
        end
    end

    local hrp = character:WaitForChild("HumanoidRootPart")

    task.spawn(function()
        while character and character.Parent and hrp and hrp.Parent do
            if hrp.AssemblyLinearVelocity.Y > 46 and not anglecooldown then
                anglecooldown = true

                task.delay(0.75, function()
                    anglecooldown = false
                end)

                hrp.AssemblyLinearVelocity += Vector3.new(0, 127.5, 0)
            end

            task.wait()
        end
    end)
end

local Player = game:GetService("Players").LocalPlayer

if Player.Character then
    anglehigher(Player.Character)
end

Player.CharacterAdded:Connect(function(Character)
    anglehigher(Character)
end)
