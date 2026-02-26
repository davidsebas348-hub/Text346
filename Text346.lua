local args = {
    [1] = "Break"
}

for i = 1, 10000000 do
    game:GetService("ReplicatedStorage").ActivateGear:FireServer(unpack(args))
end
