import sys
import os
from PIL import Image, ImageDraw, ImageFont

def get_font(size):
    """
    Attempts to load a standard system font. 
    Falls back to default if necessary.
    """
    # Common font paths for Windows, Linux, and macOS
    font_candidates = [
        "arial.ttf",             # Windows / Standard
        "DejaVuSans.ttf",        # Linux
        "Arial.ttf",             # macOS
        "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf",
        "/System/Library/Fonts/Supplemental/Arial.ttf"
    ]

    for font_name in font_candidates:
        try:
            return ImageFont.truetype(font_name, size)
        except OSError:
            continue
            
    print("Warning: Could not load a system font. Using default (will be very small).")
    return ImageFont.load_default()

def render_grid(input_file, output_file="grid_visualization_labeled.png", img_size=10000):
    print(f"Reading {input_file}...")
    
    try:
        with open(input_file, 'r') as f:
            lines = f.read().strip().split('\n')
    except FileNotFoundError:
        print(f"Error: Could not find {input_file}.")
        return

    # Parse coordinates
    coords = []
    for line in lines:
        if ',' in line:
            parts = line.strip().split(',')
            # Only take the first two numbers in case there's extra data
            x, y = int(parts[0]), int(parts[1])
            coords.append((x, y))

    if not coords:
        print("No coordinates found.")
        return

    # 1. Determine Bounding Box
    min_x = min(c[0] for c in coords)
    max_x = max(c[0] for c in coords)
    min_y = min(c[1] for c in coords)
    max_y = max(c[1] for c in coords)

    data_width = max_x - min_x
    data_height = max_y - min_y
    
    print(f"Grid: {data_width}x{data_height} | Bounds: X({min_x}-{max_x}) Y({min_y}-{max_y})")

    # 2. Calculate Scale
    # Add padding so text/dots don't get cut off at the edge
    padding = 400 
    draw_area_size = img_size - (padding * 2)

    scale_x = draw_area_size / data_width if data_width > 0 else 1
    scale_y = draw_area_size / data_height if data_height > 0 else 1
    scale = min(scale_x, scale_y)
    
    print(f"Scale factor: {scale:.4f}")

    # 3. Transform Coordinates
    # Store tuples of (pixel_x, pixel_y, original_x, original_y)
    draw_data = []
    for x, y in coords:
        px = (x - min_x) * scale + padding
        py = (y - min_y) * scale + padding
        draw_data.append((px, py, x, y))

    # 4. Render
    print("Rendering image...")
    
    # Dark gray background
    img = Image.new('RGB', (img_size, img_size), (30, 30, 30))
    draw = ImageDraw.Draw(img)

    # Prepare Font
    # Font size is scaled roughly to image size to be readable
    font_size = 10 
    font = get_font(font_size)

    # Draw the Polygon (Green Fill)
    poly_points = [(d[0], d[1]) for d in draw_data]
    draw.polygon(poly_points, fill=(0, 100, 0), outline=(50, 200, 50), width=5)

    # Draw Points and Text
    # Radius of red dots
    r = 25 
    
    for px, py, ox, oy in draw_data:
        # Draw Red Dot
        draw.ellipse([px - r, py - r, px + r, py + r], fill=(255, 50, 50))
        
        # Prepare Text
        text_label = f"{ox},{oy}"
        
        # Calculate text position (slightly offset to the bottom right of the dot)
        text_x = px + r + 10
        text_y = py + r + 10
        
        # Draw Text Stroke (Black outline around text for readability)
        stroke_width = 4
        draw.text((text_x, text_y), text_label, font=font, fill="white", stroke_width=stroke_width, stroke_fill="black")

    # 5. Save
    print(f"Saving to {output_file}...")
    Image.MAX_IMAGE_PIXELS = None # Allow large image processing
    img.save(output_file)
    print("Done!")

if __name__ == "__main__":
    # Create dummy data if input.txt doesn't exist
    if not os.path.exists("input.txt"):
        with open("input.txt", "w") as f:
            f.write("7,1\n11,1\n11,7\n9,7\n9,5\n2,5\n2,3\n7,3")
            
    render_grid("input.txt")