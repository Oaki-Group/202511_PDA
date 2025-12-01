%% MainScriptForWeightDiag_plot - Main script for weight diagram plotting
%% ウェイトダイアグラムプロット用メインスクリプト
%
% This script generates weight diagrams from ES-LiR results
% このスクリプトはES-LiRの結果からウェイトダイアグラムを生成します

%% Ready for plotting 1: Get descriptor names / プロット準備1: 記述子名の取得
name_source_file = 'DatasetG_Train+Test.csv';
target ='Ttrs';
descriptor_ind = 1:13;

[raw_descriptor, raw_target, descriptor_names, var_names] = ...
    get_sourcefile_name(name_source_file,target,descriptor_ind);

%% Ready for plotting 2: Get coefficients / プロット準備2: 係数の取得
coefficient_source_file = 'DatasetG_Train+Test_sorted_intercept_weight_list.csv';

[intercept_set,coefficient_set] = ...
    get_coefficient_fromcsv(coefficient_source_file, descriptor_ind);

%% Weighted diagram / ウェイトダイアグラム
fig = figure;

% Plot weight diagram for top 100 CVE results / CVE上位100件のウェイトダイアグラムをプロット
WeightedDiag_plot(coefficient_set(1:100, :)', descriptor_names);
xlabel('CVE top100','fontsize',21);

% Set color axis limits / カラー軸の範囲を設定
%%caxis_absmax = 0.8*max(abs(min(min(coefficient_set))),abs(max(max(coefficient_set))));
caxis_absmax = 20;
caxis([-caxis_absmax, caxis_absmax]);
title(strcat('ES-LiR Weight Diagram'));

