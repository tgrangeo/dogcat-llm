import sys
import torch
from torchvision import models
from PIL import Image

device = torch.device("cuda" if torch.cuda.is_available() else "cpu")

weights = models.ResNet18_Weights.IMAGENET1K_V1
model = models.resnet18(weights=None)
model.fc = torch.nn.Linear(model.fc.in_features, 2)
model.load_state_dict(torch.load("catdog_resnet18.pth", map_location=device))
model.to(device)
model.eval()

transform = weights.transforms()

img = Image.open(sys.argv[1]).convert("RGB")
x = transform(img).unsqueeze(0).to(device)

with torch.no_grad():
    pred = model(x).argmax(1).item()

print("Dog" if pred == 1 else "Cat")