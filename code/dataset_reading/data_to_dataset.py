import os
import pandas as pd
import pathlib as path 
import torch 
from torch.utils.data import Dataset, DataLoader
import numpy as np
import cv2
from locations_classes import LocationRegistry
from labels_validation import validate_screen

LOCATIONS = LocationRegistry()
DATASET_PATH = path.Path('code/dataset/')
CSV_PATH = DATASET_PATH / 'metadata_multitask.csv'
IMAGES_PATH = DATASET_PATH / 'images'

# print(LOCATIONS.get_name((0, 0x16))) = Right Stairs  --> EXEMPLO
# print(LOCATIONS.get_name((0, 16))) = Hall 2F --> EXEMPLO

class SceneClassificationDataset(Dataset):
    def __init__(self, transform):
        try:
            self.csv_data = pd.read_csv(CSV_PATH)
        except FileNotFoundError:
            raise FileNotFoundError(f'CSV não encontrado: {CSV_PATH}')
        self.transform = transform #não entendi totalmente

    def __len__(self):
        return len(self.csv_data)

    def __getitem__(self, index):
        img_name = self.csv_data.iloc[index, 1]
        img = cv2.imread( str(IMAGES_PATH / img_name) )
        img = cv2.cvtColor(img, cv2.COLOR_BGR2RGB) 
        y_location = torch.tensor(self.csv_data.iloc[index, 3], self.csv_data.iloc[index, 4]) # sempre precisa do tensor? Ele é o tipo de dado lá pelo q me lembro
        y_cut = torch.tensor(self.csv_data.iloc[index, 5])
        y_screen = torch.tensor(validate_screen(self.csv_data.iloc[index, 7]))

        if self.transform:
            img = self.transform(img)

        return [img, y_location, y_cut, y_screen]




