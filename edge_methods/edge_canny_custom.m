function [edge_binary, edge_strength] = edge_canny_custom(gray_img, thresholds)
%EDGE_CANNY_CUSTOM Wrapper for built-in Canny detector.
    edge_binary = edge(gray_img, 'canny', thresholds);
    edge_strength = double(edge_binary);
end
