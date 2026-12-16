clc;
clear;
%% QAM init
M = 16;
binIn = 8;
binLlr = 16;
dispersion = 0.25;
% просчет остальных параметров

m = sqrt(M);
if(floor(m) ~= m || log2(m) ~= floor(log2(m)))
    error("QAM need be square and step of 2");
end
autoSize = floor(2^(binIn-1) / m);

k_i    = (-m+1):2:(m-1);
bdec = (0:(m-1));
bits_i = string(dec2bin(bitxor(bdec, bitshift(bdec,-1)), log2(m)));
%% 
constellation = k_i * autoSize;
dispersionResize = dispersion * autoSize^2;

ch_const_bits = zeros(m, log2(m));
for i = 1:m
    ch_const_bits(i, :) = char(bits_i(i)) - '0';
end


AllLlrSimpl = zeros(2^binIn, log2(m));
xs = (-2^(binIn-1)):(2^(binIn-1)-1);
for x = xs
    AllLlrSimpl(x + 2^(binIn-1) + 1, :) = ...
            simplif_llr(x, constellation, ch_const_bits, m, dispersionResize);
end

save simpl_llr.mat AllLlrSimpl;
%%
figure;
plot(xs, AllLlrSimpl(:, 1));
title("MSB");
figure;
plot(xs, AllLlrSimpl(:, 2));
title("LSB");
%%
maxl = max(abs(AllLlrSimpl(:)));
nowLog = floor(log2(maxl)) + 2;
shift = binLlr - nowLog;

AllLlrSimplBits = reshape(string(dec2bin(...
    mod(round(AllLlrSimpl * 2^shift), 2^binLlr), binLlr)), 2^binIn, log2(m));

AllLlrSimplBitsOut = AllLlrSimplBits(:, 1) + AllLlrSimplBits(:, 2);

vals = bin2dec(AllLlrSimplBits);
isNeg = startsWith(AllLlrSimplBits, "1");
vals(isNeg) = vals(isNeg) - 2^binLlr;

roundDec = vals / 2^shift;
Errs = AllLlrSimpl - roundDec;

maxErr = max(abs(Errs(:)));
meanErr = mean(abs(Errs(:)));


fprintf('maxErr = %g, expected error = %g, MeanErr = %g\n', maxErr, 2^(-(shift+1)), meanErr);
save bitOut.mat AllLlrSimplBitsOut;
%%
fid = fopen('rom_llr.mem', 'w');
fprintf(fid, '%s\n', AllLlrSimplBitsOut);
fclose(fid);
%dlmwrite('rom_llr.mem', AllLlrSimplBitsOut, 'precision', '%s');