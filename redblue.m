% redblue - Red and blue diverging colormap
% 赤と青の発散カラーマップ
%
% REDBLUE(M) returns an M-by-3 matrix containing a red-blue colormap.
% REDBLUE(M) は赤青カラーマップを含むM行3列の行列を返します。
%
% The colors begin with bright blue, range through shades of
% blue to white, and then through shades of red to bright red.
% 色は明るい青から始まり、青の濃淡を経て白に至り、
% その後赤の濃淡を経て明るい赤に至ります。
%
% REDBLUE, by itself, is the same length as the current figure's
% colormap. If no figure exists, MATLAB creates one.
% 引数なしのREDBLUEは、現在の図のカラーマップと同じ長さになります。
% 図が存在しない場合、MATLABは新しい図を作成します。
%
% Example / 例:
%   colormap(redblue)
%
% See also HSV, GRAY, HOT, BONE, COPPER, PINK, FLAG, COLORMAP, RGBPLOT.
%
% Author: Adam Auton, 9th October 2009

function c = redblue(m)

% Default to current colormap size / デフォルトは現在のカラーマップサイズ
if nargin < 1, m = size(get(gcf,'colormap'),1); end

if (mod(m,2) == 0)
    % Even number of colors / 偶数の色数
    % From [0 0 1] to [1 1 1], then [1 1 1] to [1 0 0]
    % [0 0 1]から[1 1 1]へ、次に[1 1 1]から[1 0 0]へ
    m1 = m*0.5;
    r = (0:m1-1)'/max(m1-1,1);
    g = r;
    r = [r; ones(m1,1)];
    g = [g; flipud(g)];
    b = flipud(r);
else
    % Odd number of colors / 奇数の色数
    % From [0 0 1] to [1 1 1] to [1 0 0]
    % [0 0 1]から[1 1 1]を経て[1 0 0]へ
    m1 = floor(m*0.5);
    r = (0:m1-1)'/max(m1,1);
    g = r;
    r = [r; ones(m1+1,1)];
    g = [g; 1; flipud(g)];
    b = flipud(r);
end

% Combine RGB channels / RGBチャンネルを結合
c = [r g b];   

