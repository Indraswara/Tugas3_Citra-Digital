function [edge_binary, edge_strength] = edge_laplace(gray_img, threshold)
%EDGE_LAPLACE Manual Laplacian edge operator with zero-crossing detection.
% 4-neighbor Laplacian (cross-shaped)
    kernel = [0 1 0; 1 -4 1; 0 1 0];
    response = conv2(gray_img, kernel, 'same');
    edge_strength = normalize_to_unit(abs(response));
    edge_binary = zero_crossing_edges(response, threshold);
end
