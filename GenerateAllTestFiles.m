%% GenerateAllTestFiles.m
% Synthetic EOTS Flight Data Generator
% DRDO Vocational Training Project

clc;
clear;
close all;

N = 300;                       % Duration = 300 sec
Time = (0:N-1)';

%% Base Flight Data

Azimuth_base = 20 + 5*sin(Time/40);
Elevation_base = 10 + 0.1*Time + 2*sin(Time/50);
Range_base = 1000 + 20*Time + 100*sin(Time/30);

%% ==========================================================
%% 1. NORMAL FLIGHT
%% ==========================================================

T = table(Time,Azimuth_base,Elevation_base,Range_base,...
    'VariableNames',{'Time','Azimuth','Elevation','Range'});

writetable(T,'Flight_Normal.csv');

%% ==========================================================
%% 2. NOISY FLIGHT
%% ==========================================================

Azimuth = Azimuth_base + randn(size(Time))*0.8;
Elevation = Elevation_base + randn(size(Time))*0.5;
Range = Range_base + randn(size(Time))*20;

T = table(Time,Azimuth,Elevation,Range,...
    'VariableNames',{'Time','Azimuth','Elevation','Range'});

writetable(T,'Flight_Noisy.csv');

%% ==========================================================
%% 3. MISSING DATA
%% ==========================================================

Azimuth = Azimuth_base;
Elevation = Elevation_base;
Range = Range_base;

Range(50) = NaN;
Range(100) = NaN;
Range(150) = NaN;
Elevation(200) = NaN;

T = table(Time,Azimuth,Elevation,Range,...
    'VariableNames',{'Time','Azimuth','Elevation','Range'});

writetable(T,'Flight_MissingData.csv');

%% ==========================================================
%% 4. SUDDEN MANEUVER
%% ==========================================================

Azimuth = Azimuth_base;
Elevation = Elevation_base;
Range = Range_base;

Azimuth(150:180) = Azimuth(150:180) + 20;
Elevation(150:180) = Elevation(150:180) + 10;

T = table(Time,Azimuth,Elevation,Range,...
    'VariableNames',{'Time','Azimuth','Elevation','Range'});

writetable(T,'Flight_Maneuver.csv');

%% ==========================================================
%% 5. INVALID DATA
%% ==========================================================

Azimuth = Azimuth_base;
Elevation = Elevation_base;
Range = Range_base;

Azimuth(100) = 500;      % Invalid Azimuth
Elevation(150) = 120;    % Invalid Elevation

T = table(Time,Azimuth,Elevation,Range,...
    'VariableNames',{'Time','Azimuth','Elevation','Range'});

writetable(T,'Flight_Invalid.csv');

%% ==========================================================
%% 6. TRACKING LOSS
%% ==========================================================

Azimuth = Azimuth_base;
Elevation = Elevation_base;
Range = Range_base;

Azimuth(120:140) = NaN;
Elevation(120:140) = NaN;
Range(120:140) = NaN;

T = table(Time,Azimuth,Elevation,Range,...
    'VariableNames',{'Time','Azimuth','Elevation','Range'});

writetable(T,'Flight_TrackingLoss.csv');

%% ==========================================================
%% 7. HIGH SPEED TARGET
%% ==========================================================

Azimuth = 20 + 8*sin(Time/20);
Elevation = 15 + 0.2*Time;
Range = 1000 + 50*Time;

T = table(Time,Azimuth,Elevation,Range,...
    'VariableNames',{'Time','Azimuth','Elevation','Range'});

writetable(T,'Flight_HighSpeed.csv');

%% ==========================================================
%% 8. DESCENDING TARGET
%% ==========================================================

Azimuth = 25 + 4*sin(Time/35);
Elevation = 60 - 0.15*Time;
Range = 8000 - 15*Time;

T = table(Time,Azimuth,Elevation,Range,...
    'VariableNames',{'Time','Azimuth','Elevation','Range'});

writetable(T,'Flight_Descending.csv');

%% ==========================================================
%% 9. ZIG-ZAG TARGET
%% ==========================================================

Azimuth = 20 + 10*square(Time/20);
Elevation = 15 + 2*sin(Time/10);
Range = 1000 + 25*Time;

T = table(Time,Azimuth,Elevation,Range,...
    'VariableNames',{'Time','Azimuth','Elevation','Range'});

writetable(T,'Flight_ZigZag.csv');

%% ==========================================================
%% COMPLETED
%% ==========================================================

disp('========================================');
disp('ALL TEST FILES GENERATED SUCCESSFULLY');
disp('========================================');

disp('Flight_Normal.csv');
disp('Flight_Noisy.csv');
disp('Flight_MissingData.csv');
disp('Flight_Maneuver.csv');
disp('Flight_Invalid.csv');
disp('Flight_TrackingLoss.csv');
disp('Flight_HighSpeed.csv');
disp('Flight_Descending.csv');
disp('Flight_ZigZag.csv');