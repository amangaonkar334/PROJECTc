image1 = zeros(200, 200, 3, 'uint8');
image1(1:100, :, 3) = 255;

image2 = zeros(200, 200, 3, 'uint8');
image2(101:200, :, 2) = 255;

added = imadd(image1, image2);
subtracted = imsubtract(image1, image2);
blended = imlincomb(0.6, image1, 0.4, image2);

mask1 = zeros(200, 200, 'uint8');
mask1(51:150, 51:150) = 255;

mask2 = zeros(200, 200, 'uint8');
mask2(101:180, 101:180) = 255;

bit_and = bitand(mask1, mask2);
bit_or = bitor(mask1, mask2);
bit_xor = bitxor(mask1, mask2);
bit_not = bitcmp(mask1);

figure;
subplot(2, 4, 1);
imshow(added);
title('Addition Result');

subplot(2, 4, 2);
imshow(subtracted);
title('Subtraction Result');

subplot(2, 4, 3);
imshow(blended);
title('Blending Result');

subplot(2, 4, 5);
imshow(bit_and);
title('Bitwise AND');

subplot(2, 4, 6);
imshow(bit_or);
title('Bitwise OR');

subplot(2, 4, 7);
imshow(bit_xor);
title('Bitwise XOR');

subplot(2, 4, 8);
imshow(bit_not);
title('Bitwise NOT (Image 1)');