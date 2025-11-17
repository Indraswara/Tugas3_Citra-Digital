function norm_img = normalize_to_unit(img)
%NORMALIZE_TO_UNIT Scale array values to [0, 1].
    img = img - min(img(:));
    max_val = max(img(:));
    if max_val == 0
        norm_img = zeros(size(img));
    else
        norm_img = img ./ max_val;
    end
end
