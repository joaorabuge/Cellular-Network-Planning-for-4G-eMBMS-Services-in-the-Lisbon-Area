%% Create figure
figure1 = figure('name','Propagation Losses Graphic','NumberTitle','off','Color',[1 1 1],'PaperPosition',[0.6345 6.345 20.3 15.23],'PaperSize',[20.98 29.68]);
set(figure1, 'Position', [0 0 930 520])
movegui(figure1,'center')

%% Create axes
axes1 = axes('XTick',[0 520 1040 1560 2080 2600],'YTick',[0 520 1040 1560 2080],'Parent',figure1);
axis(axes1,[0 2600 0 2080]);
xlabel(axes1,'x [m]');
ylabel(axes1,'y [m]');
hold(axes1,'all');

% Each simulator export can contain a different subset of the loss bands.
bands = {
    'more150dB',  'mais de 150dB',  [0.1 0.1 0];
    '140to150dB', '140 - 150dB',   [0.25 0.15 0];
    '130to140dB', '130 - 140dB',   [0.4 0.2 0];
    '120to130dB', '120 - 130dB',   [0.55 0.25 0];
    '110to120dB', '110 - 120dB',   [0.7 0.30 0];
    '100to110dB', '100 - 110dB',   [0.85 0.35 0];
    '90to100dB',  '90 - 100dB',    [1 0.35 0];
    '80to90dB',   '80 - 90dB',     [1 0.50 0];
    '70to80dB',   '70 - 80dB',     [1 0.65 0];
    'less70dB',   'menos de 70dB', [1 0.80 0]
};

dataDir = fileparts(mfilename('fullpath'));
for k = 1:size(bands, 1)
    filename = fullfile(dataDir, ['propagation_losses_' bands{k,1} '.txt']);
    fileInfo = dir(filename);
    if isempty(fileInfo) || fileInfo.bytes == 0
        continue;
    end
    coords = load(filename, '-ascii');
    if ~isempty(coords)
        scatter(axes1, coords(:,1), coords(:,2), 'Marker', '.', ...
            'MarkerEdgeColor', bands{k,3}, 'DisplayName', bands{k,2});
    end
end

if isempty(get(axes1, 'Children'))
    warning('No propagation loss samples found in %s', dataDir);
else
    legend(axes1, 'Location', 'EastOutside');
end
