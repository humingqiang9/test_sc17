// PlayerInputHandler.cpp
// Implementation of the player input handler component for Unreal Engine
#include "PlayerInputHandler_93j2k.h"
#include "Engine/Engine.h"
#include "GameFramework/PlayerController.h"
#include "Components/InputComponent.h"

// Constructor
UPlayerInputHandlerComponent::UPlayerInputHandlerComponent()
{
	// Set this component to be initialized when the game starts
	PrimaryComponentTick.bCanEverTick = true;
	
	// Bind input actions
	bWantsInitializeComponent = true;
}

// Initialize the component
void UPlayerInputHandlerComponent::InitializeComponent()
{
	Super::InitializeComponent();
	
	// Setup input mappings
	SetupInputBindings();
}

// Setup input bindings
void UPlayerInputHandlerComponent::SetupInputBindings()
{
	APlayerController* PC = Cast<APlayerController>(GetOwner());
	if (PC && PC->InputComponent)
	{
		// Bind action events
		PC->InputComponent->BindAction("Jump", IE_Pressed, this, &UPlayerInputHandlerComponent::JumpPressed);
		PC->InputComponent->BindAction("Jump", IE_Released, this, &UPlayerInputHandlerComponent::JumpReleased);
		
		// Bind axis events
		PC->InputComponent->BindAxis("MoveForward", this, &UPlayerInputHandlerComponent::MoveForward);
		PC->InputComponent->BindAxis("MoveRight", this, &UPlayerInputHandlerComponent::MoveRight);
		
		// Bind mouse input
		PC->InputComponent->BindAxis("Turn", this, &UPlayerInputHandlerComponent::Turn);
		PC->InputComponent->BindAxis("LookUp", this, &UPlayerInputHandlerComponent::LookUp);
	}
}

// Called every frame
void UPlayerInputHandlerComponent::TickComponent(float DeltaTime, ELevelTick TickType, FActorComponentTickFunction* ThisTickFunction)
{
	Super::TickComponent(DeltaTime, TickType, ThisTickFunction);

	// Handle continuous input or update logic here
}

// Movement input functions
void UPlayerInputHandlerComponent::MoveForward(float Value)
{
	if (Value != 0.0f)
	{
		// Find the owning actor's controller
		APawn* Pawn = Cast<APawn>(GetOwner());
		AController* Controller = Pawn ? Pawn->GetController() : nullptr;
		
		if (Controller)
		{
			// Add movement in the forward direction
			const FRotator Rotation = Controller->GetControlRotation();
			const FVector Direction = FRotationMatrix(Rotation).GetScaledAxis(EAxis::X);
			Pawn->AddMovementInput(Direction, Value);
		}
	}
}

void UPlayerInputHandlerComponent::MoveRight(float Value)
{
	if (Value != 0.0f)
	{
		APawn* Pawn = Cast<APawn>(GetOwner());
		AController* Controller = Pawn ? Pawn->GetController() : nullptr;
		
		if (Controller)
		{
			// Add movement in the right direction
			const FRotator Rotation = Controller->GetControlRotation();
			const FVector Direction = FRotationMatrix(Rotation).GetScaledAxis(EAxis::Y);
			Pawn->AddMovementInput(Direction, Value);
		}
	}
}

// Look input functions
void UPlayerInputHandlerComponent::Turn(float Value)
{
	APawn* Pawn = Cast<APawn>(GetOwner());
	AController* Controller = Pawn ? Pawn->GetController() : nullptr;
	
	if (Controller)
	{
		Controller->AddYawInput(Value);
	}
}

void UPlayerInputHandlerComponent::LookUp(float Value)
{
	APawn* Pawn = Cast<APawn>(GetOwner());
	AController* Controller = Pawn ? Pawn->GetController() : nullptr;
	
	if (Controller)
	{
		Controller->AddPitchInput(Value);
	}
}

// Action input functions
void UPlayerInputHandlerComponent::JumpPressed()
{
	OnJumpStarted.Broadcast();
}

void UPlayerInputHandlerComponent::JumpReleased()
{
	OnJumpReleased.Broadcast();
}

// Function to bind to custom events
void UPlayerInputHandlerComponent::SetupCustomInputBinding(const FString& ActionName, const TFunction<void()>& Callback)
{
	// This would be used to bind custom actions dynamically
	// Implementation depends on specific requirements
}