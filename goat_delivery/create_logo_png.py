#!/usr/bin/env python3
"""
Create PNG logo files for GOAT DELIVERY app
This script creates placeholder PNG files for the splash screen and app icon
"""

from PIL import Image, ImageDraw
import os

def create_logo_png():
    """Create a simple PNG logo for the app"""
    # Create a 512x512 image with transparent background
    size = (512, 512)
    img = Image.new('RGBA', size, (0, 0, 0, 0))
    draw = ImageDraw.Draw(img)
    
    # Colors
    primary_color = (196, 98, 45)  # #C4622D
    teal_color = (0, 77, 64)       # #004D40
    white_color = (255, 255, 255)
    
    # Draw location pin shape
    center_x, center_y = 256, 256
    pin_width, pin_height = 200, 280
    
    # Pin body (ellipse)
    pin_left = center_x - pin_width // 2
    pin_top = center_y - pin_height // 2 + 40
    pin_right = center_x + pin_width // 2
    pin_bottom = center_y + 40
    
    # Draw pin outline
    draw.ellipse([pin_left-2, pin_top-2, pin_right+2, pin_bottom+2], fill=teal_color)
    draw.ellipse([pin_left, pin_top, pin_right, pin_bottom], fill=primary_color)
    
    # Draw pin point
    point_coords = [
        (center_x, center_y + 60),
        (center_x - 20, center_y + 20),
        (center_x + 20, center_y + 20)
    ]
    draw.polygon(point_coords, fill=primary_color)
    
    # Draw goat head (simplified)
    head_center_x, head_center_y = center_x, center_y - 20
    head_width, head_height = 80, 100
    
    # Head shape
    head_left = head_center_x - head_width // 2
    head_top = head_center_y - head_height // 2
    head_right = head_center_x + head_width // 2
    head_bottom = head_center_y + head_height // 2
    
    draw.ellipse([head_left, head_top, head_right, head_bottom], fill=white_color)
    
    # Ears
    ear_size = 20
    draw.ellipse([head_left - 5, head_top + 10, head_left + ear_size, head_top + 40], fill=white_color)
    draw.ellipse([head_right - ear_size + 5, head_top + 10, head_right + 5, head_top + 40], fill=white_color)
    
    # Eyes
    eye_size = 8
    draw.ellipse([head_center_x - 20, head_center_y - 10, head_center_x - 20 + eye_size, head_center_y - 10 + eye_size], fill=teal_color)
    draw.ellipse([head_center_x + 12, head_center_y - 10, head_center_x + 12 + eye_size, head_center_y - 10 + eye_size], fill=teal_color)
    
    # Nose
    nose_coords = [
        (head_center_x - 5, head_center_y + 5),
        (head_center_x + 5, head_center_y + 5),
        (head_center_x, head_center_y + 15)
    ]
    draw.polygon(nose_coords, fill=(141, 110, 99))
    
    # Beard
    beard_width, beard_height = 20, 40
    beard_left = head_center_x - beard_width // 2
    beard_top = head_bottom - 20
    draw.ellipse([beard_left, beard_top, beard_left + beard_width, beard_top + beard_height], fill=white_color)
    
    return img

def main():
    """Create all required PNG assets"""
    # Create assets directory if it doesn't exist
    os.makedirs('assets/branding', exist_ok=True)
    
    # Create main logo
    logo = create_logo_png()
    
    # Save different sizes
    logo.save('assets/branding/goat_logo.png')
    logo.save('assets/branding/goat_logo_dark.png')  # Same for now
    
    # Create app icon (1024x1024 for iOS)
    app_icon = logo.resize((1024, 1024), Image.LANCZOS)
    app_icon.save('assets/branding/goat_app_icon.png')

    # Create adaptive icon foreground (512x512)
    adaptive_icon = logo.resize((512, 512), Image.LANCZOS)
    adaptive_icon.save('assets/branding/goat_logo_adaptive.png')
    
    print("✅ PNG logo assets created successfully!")
    print("📁 Files created:")
    print("   - assets/branding/goat_logo.png")
    print("   - assets/branding/goat_logo_dark.png")
    print("   - assets/branding/goat_app_icon.png")
    print("   - assets/branding/goat_logo_adaptive.png")

if __name__ == "__main__":
    main()
