function [edge_binary, edge_strength] = edge_log(gray_img, sigma, threshold)
%EDGE_LOG Laplacian of Gaussian edge detector.
    kernel = log_kernel(sigma);
    response = conv2(gray_img, kernel, 'same');
    magnitude = abs(response);
    edge_strength = normalize_to_unit(magnitude);
    edge_binary = edge_strength > threshold;
end

function kernel = log_kernel(sigma)
    half_size = ceil(3 * sigma);
    [x, y] = meshgrid(-half_size:half_size, -half_size:half_size);
    norm_factor = (x.^2 + y.^2 - 2 * sigma^2) ./ (sigma^4);
    kernel = norm_factor .* exp(-(x.^2 + y.^2) / (2 * sigma^2));
    kernel = kernel - mean(kernel(:));
end