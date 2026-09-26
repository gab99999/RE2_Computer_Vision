import torch
import dxcam
import time
from PIL import Image
import easyocr
import cv2

print("Você tem 5 segundos para trocar pra janela do BizHawk...")
time.sleep(5)

print(torch.cuda.is_available()) 
print(torch.cuda.get_device_name(0))

camera = dxcam.create(device_idx=0, output_idx=0)

left = 400
top = 58
right = 1545
bottom = 985

#camera.start(region=(left, top, right, bottom), target_fps=60)
#camera.is_capturing

n_capturas = 2
intervalo = 2  # segundos entre cada captura

for i in range(n_capturas):
    frame = camera.grab(region=(left, top, right, bottom))
    if frame is not None:
        Image.fromarray(frame).save(f"teste_captura_{i}.png")
        print(f"Salvou teste_captura_{i}.png")
    time.sleep(intervalo)

print("Terminou.")

#camera.stop()
#camera.is_capturing

img = cv2.imread('teste_captura_0.png')
img_upscaled = cv2.resize(img, None, fx=3, fy=3, interpolation=cv2.INTER_CUBIC)

reader = easyocr.Reader(['en'])  # idiomas esperados no jogo
resultados = reader.readtext(img_upscaled)


for (bbox, texto, confianca) in resultados:
    if confianca > 0.4:
        print(f"'{texto}' — confiança: {confianca:.2f} — posição: {bbox}")

