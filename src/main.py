import torch
from torch import nn
from torch.utils.data import DataLoader
from torchvision import models, datasets, transforms

device = torch.device("cuda" if torch.cuda.is_available() else "cpu")

weights = models.ResNet18_Weights.IMAGENET1K_V1
model = models.resnet18(weights=weights)
model.fc = nn.Linear(model.fc.in_features, 2)
model.to(device)

transform = weights.transforms()

dataset = datasets.ImageFolder("data/PetImages", transform=transform)
train_loader = DataLoader(dataset, batch_size=32, shuffle=True)

loss_fn = nn.CrossEntropyLoss()
optimizer = torch.optim.Adam(model.parameters(), lr=1e-4)

for epoch in range(5):
    model.train()
    for x, y in train_loader:
        x, y = x.to(device), y.to(device)
        optimizer.zero_grad()
        pred = model(x)
        loss = loss_fn(pred, y)
        loss.backward()
        optimizer.step()

torch.save(model.state_dict(), "catdog_resnet18.pth")
