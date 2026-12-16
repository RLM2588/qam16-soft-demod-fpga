function Llr = simplif_llr(r, constellation, const_bits, m, dispersion) % вариант
% для одной оси
    log2m = 2*log2(m) / 2;
    LlrSums = zeros(log2m, 2);

    for i = 1:m
        expValue = Mexp(r, constellation(i), dispersion);

        for a = 1:log2m
            LlrSums(a, const_bits(i, a) + 1) = ...
                LlrSums(a, const_bits(i, a) + 1) + expValue;
        end
    end
    
    Llr = log(LlrSums(:, 1) ./ LlrSums(:, 2));

    function mexp = Mexp(r, s, dispersion)
        mexp = exp( - ((r - s) ^ 2) / dispersion);
    end
end