% get_sourcefile_name - Read source data file and extract descriptors and target
% ソースデータファイルを読み込み、記述子と目的変数を抽出する関数
%
% Inputs:
%   filename - Path to source CSV file / ソースCSVファイルのパス
%   target - Name of target variable column / 目的変数の列名
%   descriptor_ind - Indices of descriptors to use / 使用する記述子のインデックス
%
% Outputs:
%   raw_descriptor - Descriptor data (X) / 記述子データ (X)
%   raw_target - Target variable data (Y) / 目的変数データ (Y)
%   heading_descriptor - Column names of descriptors / 記述子の列名
%   names - Sample names / サンプル名

function [raw_descriptor,raw_target,heading_descriptor,names] = ...
    get_sourcefile_name(filename,target,descriptor_ind)

    % Calculate number of columns / 列数を計算
    N= length(descriptor_ind)+1;
    
    %%% Format specification / フォーマット指定
    FormatSpec =[];
    FormatSpec_head =[];
    for i = 1 : N
        FormatSpec      = [FormatSpec,'%f '];
        FormatSpec_head = [FormatSpec_head,'%s '];
    end
    
    FormatSpec =['%s ',FormatSpec];
    FormatSpec_head = ['%s ',FormatSpec_head];
    
    % Open and read CSV file / CSVファイルを開いて読み込む
    fileId = fopen(strcat(filename), 'r');
    headings = textscan(fileId,FormatSpec_head,1,'Delimiter',',');
    %raw = textscan(fileId, FormatSpec,'headerLines', 1 ); 
    raw = textscan(fileId, FormatSpec, 'Delimiter',',','headerLines', 1 ,'EmptyValue', -Inf); %'EmptyValue', -Inf
   % headings{1,1} = 'Sample'; %Magic words
    fclose(fileId);
    
    % Convert to table format / テーブル形式に変換
    headingStr = cellstr(string(headings)); 
    raw = table(raw{1:length(raw)},'VariableNames', headingStr);
    names = raw(:,1);
    clear headings FormatSpec FormatSpec_head fileId;

    % Find target and sample column indices / 目的変数とサンプル列のインデックスを検索
    target_ind = find(strcmp(target,headingStr));
    sample_ind = 1; %find(strcmp('Sample',headingStr));
    raw_target     = raw(:,target_ind);                      % Y 
    
    % Extract descriptor columns / 記述子列を抽出
    raw_descriptor = raw; 
    raw_descriptor(:,[sample_ind,target_ind]) = [];
    raw_descriptor = raw_descriptor(:,find(descriptor_ind)); % X
    
    % Extract descriptor headings / 記述子の見出しを抽出
    heading_descriptor = headingStr;
    heading_descriptor([sample_ind,target_ind]) = [];
    heading_descriptor = heading_descriptor(find(descriptor_ind)); % heading descriptor, X
    
end
