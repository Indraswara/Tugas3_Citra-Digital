function [edge_binary, edge_strength] = edge_log(gray_img, sigma, threshold)
%EDGE_LOG Laplacian of Gaussian edge detector with zero-crossing gating.
    kernel = log_kernel(sigma);
    response = conv2(gray_img, kernel, 'same');
    edge_strength = normalize_to_unit(abs(response));
    edge_binary = zero_crossing_edges(response, threshold);
end

function kernel = log_kernel(sigma)
    half_size = ceil(3 * sigma);
    [x, y] = meshgrid(-half_size:half_size, -half_size:half_size);
    norm_factor = (x.^2 + y.^2 - 2 * sigma^2) ./ (sigma^4);
    kernel = norm_factor .* exp(-(x.^2 + y.^2) / (2 * sigma^2));
    kernel = kernel - mean(kernel(:));
end
