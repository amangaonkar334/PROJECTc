img = zeros(200, 200, 'uint8');
img(31:170, 31:170) = 180;
[X, Y] = meshgrid(1:200, 1:200);
img((X - 100).^2 + (Y - 100).^2 <= 50^2) = 255;
for k = 20:180
    img(200 - k + 1, k) = 255;
end

blurred = imgaussfilt(img, 1.4);
edges = edge(blurred, 'canny', [0.1, 0.3]);

figure;
subplot(1, 2, 1);
imshow(img);
title('Original Image');

subplot(1, 2, 2);
imshow(edges);
title('Canny Edge Detection');