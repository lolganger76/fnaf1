shader_type canvas_item;

void fragment() {
    // Get the current pixel color.
    vec4 currentColor = texture(TEXTURE, SCREEN_UV);

    // Calculate luminance (brightness) of the pixel color.
    float luminance = dot(currentColor.rgb, vec3(0.299, 0.587, 0.114));

    // Set a threshold to discard dark pixels (adjust as needed).
    float threshold = 0.1;

    // Discard the pixel if it's below the threshold.
    if (luminance < threshold) {
        discard;
    }

    // Output the modified color.
    COLOR = currentColor;
}


