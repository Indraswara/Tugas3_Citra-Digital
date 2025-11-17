function [edge_binary, edge_strength] = edge_prewitt(gray_img, threshold)
%EDGE_PREWITT Prewitt gradient magnitude thresholding.
    Gx = [-1 0 1; -1 0 1; -1 0 1];
    Gy = [1 1 1; 0 0 0; -1 -1 -1];
    grad_x = conv2(gray_img, Gx, 'same');
    grad_y = conv2(gray_img, Gy, 'same');
    magnitude = sqrt(grad_x.^2 + grad_y.^2);
    edge_strength = normalize_to_unit(magnitude);
    edge_binary = edge_strength > threshold;
end