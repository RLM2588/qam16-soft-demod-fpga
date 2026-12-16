clc;
clear;
%%
M = 16;
binIn = 8;
m = log2(M);

load('llrs.mat', 'AllLlr') ;
load('simpl_llr.mat', 'AllLlrSimpl') ;

AllLlrErrs = zeros(2^binIn, 2^binIn, 2*log2(m));

for x = (-2^(binIn-1)):(2^(binIn-1)-1)
    for y = (-2^(binIn-1)):(2^(binIn-1)-1)
        AllLlrErrs(x + 2^(binIn-1) + 1, y + 2^(binIn-1) + 1, 1) = ...
            AllLlr(x + 2^(binIn-1) + 1, y + 2^(binIn-1) + 1, 1) - ...
            AllLlrSimpl(x + 2^(binIn-1) + 1, 1);

        AllLlrErrs(x + 2^(binIn-1) + 1, y + 2^(binIn-1) + 1, 2) = ...
            AllLlr(x + 2^(binIn-1) + 1, y + 2^(binIn-1) + 1, 2) - ...
            AllLlrSimpl(x + 2^(binIn-1) + 1, 2);

        AllLlrErrs(x + 2^(binIn-1) + 1, y + 2^(binIn-1) + 1, 3) = ...
            AllLlr(x + 2^(binIn-1) + 1, y + 2^(binIn-1) + 1, 3) - ...
            AllLlrSimpl(y + 2^(binIn-1) + 1, 1);

        AllLlrErrs(x + 2^(binIn-1) + 1, y + 2^(binIn-1) + 1, 4) = ...
            AllLlr(x + 2^(binIn-1) + 1, y + 2^(binIn-1) + 1, 4) - ...
            AllLlrSimpl(y + 2^(binIn-1) + 1, 2);
    end
end
%%
maxErr = max(abs(AllLlrErrs(:)));
meanErr = mean(abs(AllLlrErrs(:)));

fprintf('maxErr = %g, MeanErr = %g\n', maxErr, meanErr);