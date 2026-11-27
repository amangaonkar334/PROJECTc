img = zeros(200, 200, 'uint8');
img(31:170, 31:170) = 80;
[X, Y] = meshgrid(1:200, 1:200);
img((X - 100).^2 + (Y - 100).^2 <= 50^2) = 100;

equalized = histeq(img);

figure;
subplot(2, 2, 1);
imshow(img, [0, 255]);
title('Original Image');

subplot(2, 2, 2);
imhist(img);
title('Original Histogram');

subplot(2, 2, 3);
imshow(equalized, [0, 255]);
title('Equalized Image');

subplot(2, 2, 4);
imhist(equalized);
title('Equalized Histogram');