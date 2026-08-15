clc;
clear;
close all;

% ============================================================
% Low-Light Video Enhancement
% ------------------------------------------------------------
% This program enhances low-light videos using:
%   1. RGB to HSV color space conversion
%   2. Multi-scale Gaussian filtering
%   3. V-channel enhancement
%   4. Weighted fusion
%   5. HSV to RGB conversion
%
% Gaussian standard deviations:
%   sigma1 = 15
%   sigma2 = 80
%   sigma3 = 250
%
% Fusion:
%   F = 0.6 * V + 0.4 * Vnew
% ============================================================

%% Select input video
[filename, pathname] = uigetfile( ...
    {'*.mp4;*.avi', 'Video Files (*.mp4, *.avi)'}, ...
    'Select a low-light video');

if isequal(filename, 0)
    disp('No video selected. Exiting...');
    return;
end

video_path = fullfile(pathname, filename);
vid = VideoReader(video_path);

%% Create output video
[~, name, ~] = fileparts(filename);

output_path = fullfile(pathname, [name '_enhanced.avi']);

out = VideoWriter(output_path, 'Motion JPEG AVI');
out.FrameRate = vid.FrameRate;

open(out);

%% Create Gaussian filters
hsize = 15;

H1 = fspecial('gaussian', hsize, 15);
H2 = fspecial('gaussian', hsize, 80);
H3 = fspecial('gaussian', hsize, 250);

%% Process video frames
frame_num = 1;

while hasFrame(vid)

    fprintf('Processing Frame %d\n', frame_num);

    % Read frame
    frame = readFrame(vid);
    frame = im2double(frame);

    %% RGB → HSV
    hsv = rgb2hsv(frame);

    h = hsv(:,:,1);
    s = hsv(:,:,2);
    v = hsv(:,:,3);

    %% Multi-scale Gaussian filtering
    g1 = imfilter(v, H1, 'replicate');
    g2 = imfilter(v, H2, 'replicate');
    g3 = imfilter(v, H3, 'replicate');

    g = (g1 + g2 + g3) / 3;

    %% V-channel enhancement
    alpha = 0.1;
    k = alpha * mean(s(:));

    vnew = v .* (1 + k) ./ (max(v, g) + k);
    vnew = mat2gray(vnew);

    %% Weighted fusion
    F = 0.6 * v + 0.4 * vnew;
    F = mat2gray(F);

    %% Rebuild HSV image
    hsv_out(:,:,1) = h;
    hsv_out(:,:,2) = s;
    hsv_out(:,:,3) = F;

    %% HSV → RGB
    rgb_out = hsv2rgb(hsv_out);
    rgb_out = im2uint8(rgb_out);

    %% Write enhanced frame
    writeVideo(out, rgb_out);

    frame_num = frame_num + 1;

end

%% Close output video
close(out);

disp(' ');
disp('==============================================');
disp('Enhancement completed successfully!');
disp(['Output video: ' output_path]);
disp('==============================================');