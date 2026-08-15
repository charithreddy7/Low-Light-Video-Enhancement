# Low-Light Video Enhancement

A MATLAB-based low-light video enhancement system that improves the visibility of dark videos using **HSV color space processing** and **multi-scale Gaussian filtering**.

## 📌 Overview

Low-light videos often suffer from poor visibility, low brightness, and loss of important visual details.

This project enhances low-light videos by processing the **Value (V) channel** in the HSV color space while preserving the Hue and Saturation information.

The system processes the video **frame-by-frame** and generates an enhanced output video.

## 🔬 Methodology

The enhancement process follows these steps:

1. Select a low-light video using the file selection window.
2. Read the video frame-by-frame.
3. Convert each RGB frame to HSV.
4. Extract the Value (V) channel.
5. Apply multi-scale Gaussian filtering.
6. Enhance the V channel using the filtered information.
7. Fuse the original and enhanced V channels.
8. Reconstruct the HSV frame.
9. Convert the frame back to RGB.
10. Write the enhanced frame to the output video.

### Processing Pipeline

```text
Input Low-Light Video
        ↓
Read Video Frame
        ↓
RGB → HSV
        ↓
Extract V Channel
        ↓
Multi-Scale Gaussian Filtering
        ↓
V-Channel Enhancement
        ↓
Weighted Fusion
        ↓
HSV → RGB
        ↓
Enhanced Video
```

## 🌀 Multi-Scale Gaussian Filtering

Three Gaussian filters are used with different standard deviations:

* **σ = 15**
* **σ = 80**
* **σ = 250**

The filtered outputs are averaged to obtain a multi-scale representation:

```text
G = (G₁ + G₂ + G₃) / 3
```

## ⚙️ Enhancement Method

The enhanced Value channel is calculated using:

```text
k = α × mean(S)
```

where:

* `α = 0.1`
* `S` = Saturation channel

The enhanced V channel is then calculated as:

```text
Vnew = V × (1 + k) / (max(V, G) + k)
```

The resulting value is normalized using `mat2gray()`.

## 🔗 Weighted Fusion

The original and enhanced V channels are combined using:

```text
F = 0.6 × V + 0.4 × Vnew
```

The fused channel is then used to reconstruct the HSV image.

## 🛠️ Technologies Used

* MATLAB
* Image Processing Toolbox
* HSV Color Space
* Gaussian Filtering
* Video Processing

## 📋 Requirements

* MATLAB
* Image Processing Toolbox
* Input video in `.mp4` or `.avi` format

## 🚀 How to Run

1. Clone or download this repository.
2. Open the project folder in MATLAB.
3. Open:

```text
low_light_video_enhancement.m
```

4. Run the script.
5. A file selection window will appear.
6. Select a low-light video.
7. The program processes the video frame-by-frame.
8. The enhanced video is automatically generated.

The output video will be saved with `_enhanced` added to the original filename.

For example:

```text
Input:
dark_video.mp4

Output:
dark_video_enhanced.avi
```

## 📁 Project Structure

```text
LOW_LIGHT_VIDEO_ENHANCEMENT/
│
├── low_light_video_enhancement.m
├── README.md
└── .gitignore
```

## 🔮 Future Improvements

* Web-based interface for video enhancement
* Python implementation
* Real-time video enhancement
* Support for additional video formats
* Before-and-after visual comparison
* PSNR and SSIM-based evaluation
* Comparison with other low-light enhancement algorithms

## 👨‍💻 Author

**Charith Reddy**

## 📄 License

This project is created for academic and educational purposes.
