import os
import pandas as pd
import pathlib as path 
import torch 
from torch.utils.data import Dataset, DataLoader
import numpy as np
import cv2
from locations_classes import LocationRegistry
from labels_validation import validate_screen, validate_location_id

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
        self.transform = transform 

    def __len__(self):
        return len(self.csv_data)

    def __getitem__(self, index):
        img_name = self.csv_data.iloc[index, 2]
        img = cv2.imread( str(IMAGES_PATH / img_name) )
        img = cv2.cvtColor(img, cv2.COLOR_BGR2RGB)
        location_id = LOCATIONS.get_id((self.csv_data.iloc[index, 4], self.csv_data.iloc[index, 5]))
        validate_location_id(location_id, self.csv_data.iloc[index, 9], self.csv_data.iloc[index, 10],)
        y_location = torch.tensor(location_id) 
        y_cut = torch.tensor(self.csv_data.iloc[index, 6])
        y_screen = torch.tensor(validate_screen(self.csv_data.iloc[index, 8]))
        if self.transform:
            img = self.transform(img)
        return [img, y_location, y_cut, y_screen]




