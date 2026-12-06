local freezecooldown = false
local cooldown = false

local function freeze(Action, InputState)
    if InputState ~= Enum.UserInputState.Begin or freezecooldown then return end
    freezecooldown = true

    task.delay(2.5, function()
        freezecooldown = false
    end)

    local start = tick()

    while tick() - start < 1.5 do

    end
end

game:GetService("ContextActionService"):BindAction("freeze", freeze, false, Enum.KeyCode.DPadRight)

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
            if hrp.AssemblyLinearVelocity.Y > 46 and not cooldown then
                cooldown = true

                task.delay(0.7, function()
                    cooldown = false
                end)

                hrp.AssemblyLinearVelocity += Vector3.new(0, 145, 0)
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
