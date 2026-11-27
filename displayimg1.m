color = zeros(200, 200, 3, 'uint8');
color(1:100, 1:100, 3) = 255;
color(1:100, 101:200, 2) = 255;
color(101:200, 1:100, 1) = 255;
color(101:200, 101:200, 2:3) = 255;

gray = rgb2gray(color);

figure;
subplot(1, 2, 1);
imshow(gray);
title('Grayscale Image');

subplot(1, 2, 2);
imshow(color);
title('Color Image');