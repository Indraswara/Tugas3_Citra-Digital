function edge_binary = zero_crossing_edges(response, threshold)
%ZERO_CROSSING_EDGES Detect zero-crossings of Laplacian/LoG response.
%   response  : hasil konvolusi operator Laplace/LoG (bisa positif/negatif)
%   threshold : ambang 0-1 untuk variasi magnitudo di sekitar piksel

    min_resp = imerode(response, ones(3));
    max_resp = imdilate(response, ones(3));
    crossing = (min_resp < 0) & (max_resp > 0);

    mag_norm = normalize_to_unit(abs(response));
    range_mag = imdilate(mag_norm, ones(3)) - imerode(mag_norm, ones(3));

    edge_binary = crossing & (range_mag > threshold);
end
