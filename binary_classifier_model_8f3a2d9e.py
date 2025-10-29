import torch
import torch.nn as nn
import torch.nn.functional as F
import numpy as np

class BinaryClassifier(nn.Module):
    """
    A neural network model for binary classification using PyTorch.
    The model consists of an input layer, two hidden layers, and an output layer.
    """
    
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        """
        Initialize the binary classifier model.
        
        Args:
            input_size (int): Number of input features
            hidden_size1 (int): Size of the first hidden layer (default: 64)
            hidden_size2 (int): Size of the second hidden layer (default: 32)
            dropout_rate (float): Dropout rate for regularization (default: 0.2)
        """
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer for binary classification
        
        # Batch normalization layers
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
    def forward(self, x):
        """
        Forward pass through the network.
        
        Args:
            x (torch.Tensor): Input tensor of shape (batch_size, input_size)
            
        Returns:
            torch.Tensor: Output tensor of shape (batch_size, 1) with sigmoid activation
        """
        # First hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        
        return x

# Example usage and testing
if __name__ == "__main__":
    # Create an instance of the model
    input_size = 10  # Example: 10 input features
    model = BinaryClassifier(input_size)
    
    # Print the model architecture
    print("Model Architecture:")
    print(model)
    print()
    
    # Test with a sample input
    sample_input = torch.randn(5, input_size)  # Batch of 5 samples with 10 features each
    output = model(sample_input)
    
    print(f"Input shape: {sample_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Sample output: {output.flatten()}")
    
    # Show number of parameters
    total_params = sum(p.numel() for p in model.parameters())
    trainable_params = sum(p.numel() for p in model.parameters() if p.requires_grad)
    print(f"\nTotal parameters: {total_params}")
    print(f"Trainable parameters: {trainable_params}")