# Block Matching using Median Filter for aggregation

This project explores the changes in the results of the block matching algorithm when a median filter is used for aggregation instead of a box filter (or mean filter), which is the standard method. The tests are applied in Stereo Matching, Image Denoising and Edge Detection.

## Stereo Matching Results

### Input

Stereo image pair.

![Stereo Image Left](1_stereo_matching/left.png) ![Stereo Image Right](1_stereo_matching/right.png)

### Output

Left: created using box filter for aggregation.
Right: created using median filter for aggregation.

![Disparity Map - Block Matching using Box Filter](1_stereo_matching/disparity_boxfilt.png) ![Disparity Map - Block Matching using Median Filter](1_stereo_matching/disparity_medfilt.png)

## Image Denoising Results

### Input

Noisy image.

![Noisy Image](2_image_denoising/input.png)

### Output

Left: created using box filter for aggregation.
Right: created using median filter for aggregation.

![Denoised Image - Block Matching using Box Filter](2_image_denoising/output_boxfilt.png) ![Denoised Image - Block Matching using Median Filter](2_image_denoising/output_medfilt.png)

## Edge Detection Results

### Input

![Input Image](3_edge_detection/input.png)

### Output 1

Left: created using box filter for aggregation.
Right: created using median filter for aggregation.

![Output Image - Block Matching using Box Filter](3_edge_detection/output1_boxfilt.png) ![Output Image - Block Matching using Median Filter](3_edge_detection/output1_medfilt.png)

### Output 2 (Thresholding)

Left: created using box filter for aggregation.
Right: created using median filter for aggregation.

![Output Image (Thresholding) - Block Matching using Box Filter](3_edge_detection/output2_boxfilt.png) ![Output Image (Thresholding) - Block Matching using Median Filter](3_edge_detection/output2_medfilt.png)
