function result = mean_value(input_data)
    % This function calculates the mean of input data
    % Handles vectors and matrices
    
    if isempty(input_data)
        result = NaN; % Return NaN for empty input
    else
        result = sum(input_data(:)) / numel(input_data);
    end
end