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

constellationDef = zeros(m, m);
const_bits = strings(m, m);

for i = 1:m
    for q = 1:m
        constellationDef(i, q) = k_i(i) + 1j*k_i(q);
        const_bits(i, q) = bits_i(i) + bits_i(q);
    end
end

scatterplot(constellationDef(:));
clear k_i;
clear bits_i;
%% 
constellation = constellationDef * autoSize;
dispersionResize = dispersion * autoSize^2;

ch_const_bits = zeros(m, m, 2*log2(m));
for i = 1:m
    for q = 1:m
        ch_const_bits(i, q, :) = char(const_bits(i, q)) - '0';
    end
end

nums = (-2^(binIn-1)):(2^(binIn-1)-1);
AllLlr = zeros(2^binIn, 2^binIn, 2*log2(m));
for x = nums
    for y = nums
        r = x + 1j*y;

        AllLlr(x + 2^(binIn-1) + 1, y + 2^(binIn-1) + 1, :) = ...
            llr(r, constellation, ch_const_bits, m, dispersionResize);
    end
end

save llrs.mat AllLlr;
%%

for k = 1:size(AllLlr,3)
    figure('Color','w');
    surf(nums, nums, AllLlr(:,:,k));
    shading interp
    xlabel('I'); ylabel('Q'); zlabel(sprintf('LLR b_%d',k));
    title(sprintf('Бит %d', k));
    rotate3d on
end