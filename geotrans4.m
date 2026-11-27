img = zeros(400, 400, 3, 'uint8');
img(51:350, 51:350, :) = 255;

pts1_aff = [51 51; 201 51; 51 201];
pts2_aff = [11 101; 201 51; 101 251];
tform_aff = fitgeotform2d(pts1_aff, pts2_aff, 'affine');
dst_aff = imwarp(img, tform_aff, 'OutputView', imref2d(size(img)));

pts1_persp = [57 66; 369 53; 29 388; 390 391];
pts2_persp = [1 1; 300 1; 1 300; 300 300];
tform_persp = fitgeotform2d(pts1_persp, pts2_persp, 'projective');
dst_persp = imwarp(img, tform_persp, 'OutputView', imref2d([300, 300]));

figure;
subplot(1, 2, 1);
imshow(dst_aff);
title('Affine Transformation');

subplot(1, 2, 2);
imshow(dst_persp);
title('Perspective Transformation');