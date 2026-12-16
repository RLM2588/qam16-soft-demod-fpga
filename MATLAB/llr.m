function Llr = llr(r, constellation, const_bits, m, dispersion)
    log2m = 2*log2(m);
    LlrSums = zeros(log2m, 2);

    for i = 1:m
        for q = 1:m
            expValue = Mexp(r, constellation(i, q), dispersion);

            for a = 1:log2m
                LlrSums(a, const_bits(i, q, a) + 1) = ...
                    LlrSums(a, const_bits(i, q, a) + 1) + expValue;
            end
        end
    end

    Llr = log(LlrSums(:, 1) ./ LlrSums(:, 2));

    function mexp = Mexp(r, s, dispersion)
        mexp = exp( - ((real(r) - real(s)) ^2 + (imag(r) - imag(s))^2) / dispersion);
    end
end