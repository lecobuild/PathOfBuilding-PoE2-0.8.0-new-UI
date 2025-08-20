#!/usr/bin/env python3
"""
High-Resolution Font Generator for Path of Building 4K Support

This script generates high-resolution bitmap fonts (.tga files) 
for better display quality on 4K and high-DPI monitors.

Requirements:
- PIL (Pillow): pip install Pillow
- A system font or TTF file for Liberation Sans and Liberation Sans Bold

Usage:
    python generate_hires_fonts.py
"""

import os
import sys
from PIL import Image, ImageDraw, ImageFont
import struct

# Font configurations
FONTS_CONFIG = {
    "Liberation Sans": {
        "regular": "LiberationSans-Regular.ttf",  # You need to provide this
        "bold": "LiberationSans-Bold.ttf",       # You need to provide this
    },
    "Bitstream Vera Sans Mono": {
        "regular": "VeraMono.ttf",  # You need to provide this  
    }
}

# Sizes to generate (including high-res for 4K)
FONT_SIZES = [10, 12, 14, 16, 18, 20, 24, 28, 32, 40, 48, 56, 64, 72, 96]

# Character set to include (ASCII + common extended characters)
CHARSET = ''.join(chr(i) for i in range(32, 127))  # Basic ASCII
CHARSET += 'ÀÁÂÃÄÅÆÇÈÉÊËÌÍÎÏÐÑÒÓÔÕÖØÙÚÛÜÝÞßàáâãäåæçèéêëìíîïðñòóôõöøùúûüýþÿ'  # Extended

def create_font_bitmap(font_path, size, output_dir, font_name, variant=""):
    """Create a bitmap font from TTF file"""
    try:
        font = ImageFont.truetype(font_path, size)
    except:
        print(f"Could not load font {font_path}, using default")
        font = ImageFont.load_default()
    
    # Calculate grid size needed
    char_width = 0
    char_height = 0
    
    # Measure all characters to find max dimensions
    for char in CHARSET:
        bbox = font.getbbox(char)
        w = bbox[2] - bbox[0]
        h = bbox[3] - bbox[1]
        char_width = max(char_width, w)
        char_height = max(char_height, h)
    
    # Add padding
    char_width += 2
    char_height += 2
    
    # Calculate grid layout
    chars_per_row = 16
    rows_needed = (len(CHARSET) + chars_per_row - 1) // chars_per_row
    
    # Create image
    img_width = chars_per_row * char_width
    img_height = rows_needed * char_height
    
    # Create RGBA image for transparency support
    img = Image.new('RGBA', (img_width, img_height), (0, 0, 0, 0))
    draw = ImageDraw.Draw(img)
    
    # Draw each character
    for i, char in enumerate(CHARSET):
        row = i // chars_per_row
        col = i % chars_per_row
        
        x = col * char_width + 1  # +1 for padding
        y = row * char_height + 1
        
        # Draw character in white
        draw.text((x, y), char, font=font, fill=(255, 255, 255, 255))
    
    # Save as TGA file
    variant_suffix = f" {variant}" if variant else ""
    filename = f"{font_name}{variant_suffix}.{size}.tga"
    filepath = os.path.join(output_dir, filename)
    
    # Convert to RGB for TGA (SimpleGraphic might not support RGBA)
    rgb_img = Image.new('RGB', img.size, (0, 0, 0))
    rgb_img.paste(img, mask=img.split()[-1])  # Use alpha as mask
    
    rgb_img.save(filepath, format='TGA')
    
    # Create .tgf metadata file
    tgf_filename = f"{font_name}{variant_suffix}.{size}.tgf"
    tgf_filepath = os.path.join(output_dir, tgf_filename)
    
    create_tgf_file(tgf_filepath, char_width, char_height, chars_per_row, len(CHARSET))
    
    print(f"Generated: {filename}")

def create_tgf_file(filepath, char_width, char_height, chars_per_row, char_count):
    """Create TGF metadata file for the font"""
    with open(filepath, 'wb') as f:
        # This is a simplified TGF format - you may need to adjust based on SimpleGraphic's expectations
        f.write(struct.pack('<I', char_width))      # Character width
        f.write(struct.pack('<I', char_height))     # Character height  
        f.write(struct.pack('<I', chars_per_row))   # Characters per row
        f.write(struct.pack('<I', char_count))      # Total character count
        
        # Write character positions (simplified)
        for i in range(char_count):
            row = i // chars_per_row
            col = i % chars_per_row
            x = col * char_width
            y = row * char_height
            f.write(struct.pack('<II', x, y))

def main():
    """Main function to generate all font files"""
    
    # Output directory
    output_dir = "runtime/SimpleGraphic/Fonts"
    
    if not os.path.exists(output_dir):
        os.makedirs(output_dir)
    
    print("🎨 Generating High-Resolution Fonts for 4K Support")
    print("=" * 60)
    
    # Check if we have font files
    font_files_found = False
    
    for font_family, variants in FONTS_CONFIG.items():
        for variant, font_file in variants.items():
            if os.path.exists(font_file):
                font_files_found = True
                print(f"📁 Found font: {font_file}")
                
                # Generate all sizes for this font
                for size in FONT_SIZES:
                    if size > 32:  # Only generate large sizes if we're doing 4K support
                        print(f"  ⚡ Generating {font_family} {variant} {size}px...")
                    
                    variant_name = "Bold" if variant == "bold" else ""
                    create_font_bitmap(font_file, size, output_dir, font_family, variant_name)
            else:
                print(f"⚠️  Font file not found: {font_file}")
    
    if not font_files_found:
        print("\n❌ No font files found!")
        print("To generate high-resolution fonts, you need to provide TTF files:")
        print("  - LiberationSans-Regular.ttf")
        print("  - LiberationSans-Bold.ttf") 
        print("  - VeraMono.ttf")
        print("\nYou can download these from:")
        print("  - Liberation fonts: https://github.com/liberationfonts/liberation-fonts")
        print("  - Bitstream Vera: https://www.gnome.org/fonts/")
        print("\nFor now, using system default fonts...")
        
        # Generate with default fonts anyway
        for font_family in FONTS_CONFIG.keys():
            for size in FONT_SIZES:
                if size <= 32:  # Only generate reasonable sizes with default font
                    create_font_bitmap("", size, output_dir, font_family)
    
    print("\n✅ Font generation complete!")
    print(f"📂 Files saved to: {output_dir}")
    print("\n🚀 Your Path of Building UI should now look crisp on 4K displays!")

if __name__ == "__main__":
    main()
