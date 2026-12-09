% Vykresli kanaly Y, Cb, Cr po prevodu obrazu z RGB modelu do YCbCr

% (c) 2026 Pavel Rajmic, Brno University of Technology

close all
clear all

%% prevod RGB do YCbCr
obr = imread("baboon_small.jpg");
obr = im2double(obr);
obr_ycbcr = rgb2ycbcr(obr);  %vyzaduje Image Processing Toolbox

%% vykresleni kanalu syrove
figure
subplot(1,4,1)
imshow(obr)
%Y
subplot(1,4,2)
obr_Y = obr_ycbcr(:,:,1);
imshow(obr_Y)
%Cb
subplot(1,4,3)
obr_Cb = obr_ycbcr(:,:,2);
imshow(obr_Cb)
%Cr
subplot(1,4,4)
obr_Cr = obr_ycbcr(:,:,3);
imshow(obr_Cr)

%% vykresleni kanalu obarvene
figure
neutral = ones(size(obr,1),size(obr,2)) * .5;
subplot(1,4,1)
imshow(obr)
%Y
subplot(1,4,2)
imshow(obr_Y)
%Cb obarveny
subplot(1,4,3)
Cb_toshow = cat(3,neutral,obr_Cb,neutral);
imshow(ycbcr2rgb(Cb_toshow))
%Cr obarveny
subplot(1,4,4)
Cr_toshow = cat(3,neutral,neutral,obr_Cr);
imshow(ycbcr2rgb(Cr_toshow))