% Block Matching for Stereo Matching using Median Filter for aggregation
%

% Parameters
levels = 16;
windowSize = 5;
scaleFactor = 256/levels;

% Read input images
leftImg = rgb2gray(imread('left.png'));
rightImg = rgb2gray(imread('right.png'));

% Apply a Gaussian filter
leftImg = imgaussfilt(leftImg,0.6,'FilterSize',5);
rightImg = imgaussfilt(rightImg,0.6,'FilterSize',5);

% Get image size
[rows,cols] = size(leftImg);

% Convert from uint8 to double
leftImg = double(leftImg);
rightImg = double(rightImg);

% Compute initial cost
C0 = zeros(rows,cols,levels);
for d = 0:levels-1
	rightImgShifted = circshift(rightImg,d,2);
	C0(:,:,d+1) = abs(leftImg-rightImgShifted);
end

% Compute aggregated cost
C1 = medfilt3(C0,[windowSize windowSize 1]);

% Create output image
[cost,index] = min(C1,[],3);
disparity = uint8(index-1);
disparityImg = uint8(disparity*scaleFactor);

% Show output image
figure; imshow(disparityImg)

% Save output image
imwrite(disparityImg,'disparity_medfilt.png')
