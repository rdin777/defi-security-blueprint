from PIL import Image, ImageDraw, ImageFont
F = "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf"
def card(w, h, path, fs1, fs2, y1, y2, yf):
    im = Image.new("RGB", (w, h), (0, 0, 0)); d = ImageDraw.Draw(im)
    d.text((w//2, y1), "$500K LOST.", font=ImageFont.truetype(F, fs1), fill=(255,212,0), anchor="mm")
    d.text((w//2, y2), "ONE DECIMAL POINT.", font=ImageFont.truetype(F, fs2), fill=(255,255,255), anchor="mm")
    d.text((w//2, yf), "DeFi Security Lab #12", font=ImageFont.truetype(F, 40), fill=(150,150,150), anchor="mm")
    im.save(path); print("wrote", path)
card(1080, 1920, "card_vertical.png", 150, 86, 620, 800, 1150)   # 9:16 Shorts
card(1920, 1080, "card_horizontal.png", 210, 100, 380, 600, 960) # 16:9 video/thumb
