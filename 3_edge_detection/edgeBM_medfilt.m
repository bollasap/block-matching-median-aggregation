% Block Matching for Edge Detection using Median Filter for aggregation
%

% Parameters
levels = 256;
windowSize = 3;
scaleFactor = 20;
threshold = 5;

% Read input image
inputImg = rgb2gray(imread('input.png'));

% Get image size
[rows,cols] = size(inputImg);

% Convert from uint8 to double
inputImg = double(inputImg);

% Compute initial cost
C0 = zeros(rows,cols,levels);
for d = 0:levels-1
	C0(:,:,d+1) = abs(inputImg-d);
end

% Compute aggregated cost
C1 = medfilt3(C0,[windowSize windowSize 1]);

% Create output images
[cost,index] = min(C1,[],3);
outputImg1 = uint8(cost*scaleFactor);
outputImg2 = uint8((cost>threshold)*255);

% Show output images
figure; imshow(outputImg1)
figure; imshow(outputImg2)

% Save output images
imwrite(outputImg1,'output1_medfilt.png')
imwrite(outputImg2,'output2_medfilt.png')
