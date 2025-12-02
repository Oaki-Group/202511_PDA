% get_coefficient_fromcsv - Extract coefficients from CSV file
% CSVファイルから係数を抽出する関数
%
% Inputs:
%   filename - Path to CSV file / CSVファイルのパス
%   descriptor_ind - Indices of descriptors / 記述子のインデックス
%
% Outputs:
%   intercept_set - Intercept values / 切片の値
%   coefficient_set - Coefficient values / 係数の値

function [intercept_set,coefficient_set] = ...
    get_coefficient_fromcsv(filename,descriptor_ind)

    % Calculate number of columns to read / 読み込む列数を計算
    N= length(descriptor_ind)+1;
    
    %%% Format specification / フォーマット指定
    FormatSpec =[];
   % FormatSpec_head =[];
    for i = 1 : N
        FormatSpec      = [FormatSpec,'%f '];
       % FormatSpec_head = [FormatSpec_head,'%s '];
    end
    
    %FormatSpec =['%s ',FormatSpec];
    %FormatSpec_head = ['%s ',FormatSpec_head];
    
    % Open and read CSV file / CSVファイルを開いて読み込む
    fileId = fopen(strcat(filename), 'r');
    %headings = textscan(fileId,FormatSpec_head,1,'Delimiter',',');
    raw = textscan(fileId, FormatSpec, 'Delimiter',',','headerLines', 0 ,'EmptyValue', -Inf); 
   % headings{1,1} = 'Sample'; %Magic words
    fclose(fileId);
    
    % Extract coefficients and intercepts / 係数と切片を抽出
    coefficient_set = cell2mat(raw(:,1+find(descriptor_ind))); 
    intercept_set   = cell2mat(raw(:, 1));
end
