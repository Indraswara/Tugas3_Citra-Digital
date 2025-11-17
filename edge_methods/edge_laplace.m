function [edge_binary, edge_strength] = edge_laplace(gray_img, threshold)
%EDGE_LAPLACE Manual Laplacian edge operator.
    kernel = [0 1 0; 1 -4 1; 0 1 0];
    response = conv2(gray_img, kernel, 'same');
    magnitude = abs(response);
    edge_strength = normalize_to_unit(magnitude);
    edge_binary = edge_strength > threshold;
end
