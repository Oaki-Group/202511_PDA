% WeightedDiag_plot - Plot weight diagram for ES-LiR results
% ES-LiR結果のウェイトダイアグラムをプロットする関数
%
% Inputs:
%   xxx_opt - Weight matrix to plot / プロットする重み行列
%   descriptor_names - Names of descriptors for Y-axis labels / Y軸ラベル用の記述子名
%
% This function creates a heatmap visualization of the weight coefficients
% この関数は重み係数のヒートマップ可視化を作成します

function WeightedDiag_plot(xxx_opt, descriptor_names)
    z3 = xxx_opt;
    cmap = redblue(256);
    colormap(jet)
    imagesc(z3);

    % Mark zero values with gray rectangles / ゼロ値を灰色の矩形でマーク
    for i=1:size(z3,1)
        for j=1:size(z3,2)
            if z3(i,j)==0
            rectangle('Position',[j-0.5,i-0.5,1,1],'linewidth',1,'Edgecolor','[0.96 0.96 0.96]','Facecolor','[0.96 0.96 0.96]');
            end
        end
    end

    % Set background color / 背景色を設定
    % set(gca,'XTick',[],'YTick',[],'ZTick',[]);
    whitebg('k');
    set(gcf,'color','k');
    % set(gca,'Xcolor','k','Ycolor','k','Zcolor','k');

    % Configure figure properties / 図のプロパティを設定
    set(gcf,'InvertHardcopy','off');
    %set(gcf,'PaperUnits','inches','PaperPosition',[0 0 12 8])
    %axis auto;
    colorbar;
    caxis([-0.1,0.1])
    % cmap = colormap;
    % cmap(1,:)=0;
    % colormap(cmap);

    % Set Y-axis tick labels / Y軸の目盛りラベルを設定
    % Ytick: data row numbers / データ行番号, YTicklabel: Figure row numbers / 図の行番号
    set(gca,'Ytick',(1:1:size(z3,1)),'YTickLabel',(1:1:size(z3,1)));
    %set(gca,'Ytick',(1:12));%,'YTickLabel',{'EEG','HR','SV','CO','TPR','SC'});
    %set(gca,'Ytick',(1:1:12),'YTickLabel',(13:1:24));%%for Right 12ch

    % Set X-axis tick labels / X軸の目盛りラベルを設定
    set(gca,'Xtick',(1:1:size(z3,2)),'XTickLabel',(1:1:size(z3,2)));

    %ylabel('Factors','fontsize',21);

    % Set descriptor names as Y-axis labels / 記述子名をY軸ラベルとして設定
    set(gca, 'YTickLabel',descriptor_names, 'YTick',1:numel(descriptor_names))

    % Set axis labels / 軸ラベルを設定
    xlabel('CV trial','fontsize',21);
    %print(result_filename,'.png');
    %print('-dpng','test2.png');

    % Reset to white background / 白背景にリセット
    set(gcf,'color',[1,1,1]);
    whitebg([1,1,1]);
end


