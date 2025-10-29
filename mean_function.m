function result = calculate_mean(input_array)
    % This function calculates the mean of an input array
    if isempty(input_array)
        result = 0; % Return 0 for empty array
    else
        result = sum(input_array) / length(input_array);
    end
end