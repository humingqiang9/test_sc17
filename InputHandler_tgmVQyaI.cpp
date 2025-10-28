#include "PlayerInputComponent.h"
#include "GameFramework/PlayerController.h"
#include "GameFramework/Character.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"
#include "InputAction.h"
#include "Engine/World.h"

// Sets default values for this component's properties
UPlayerInputComponent::UPlayerInputComponent()
{
	// Set this component to be initialized when the game starts, and to be ticked every frame.  You can turn these features
	// off to improve performance if you don't need them.
	PrimaryComponentTick.bCanEverTick = true;
}


// Called when the game starts
void UPlayerInputComponent::BeginPlay()
{
	Super::BeginPlay();

	// Get the player controller that owns this component
	ACharacter* CharacterOwner = Cast<ACharacter>(GetOwner());
	if (CharacterOwner && CharacterOwner->GetController())
	{
		CachedPlayerController = Cast<APlayerController>(CharacterOwner->GetController());
		if (CachedPlayerController)
		{
			SetupInputBinding(CachedPlayerController);
		}
	}
}


// Called every frame
void UPlayerInputComponent::TickComponent(float DeltaTime, ELevelTick TickType, FActorComponentTickFunction* ThisTickFunction)
{
	Super::TickComponent(DeltaTime, TickType, ThisTickFunction);

	// ...
}


void UPlayerInputComponent::SetupInputBinding(APlayerController* PlayerController)
{
	if (!PlayerController) return;

	// Get the enhanced input subsystem
	if (UEnhancedInputLocalPlayerSubsystem* Subsystem = ULocalPlayer::GetSubsystem<UEnhancedInputLocalPlayerSubsystem>(PlayerController->GetLocalPlayer()))
	{
		// Add input mapping context
		// Subsystem->AddMappingContext(InputMappingContext, Priority);
	}

	// Get the input component
	if (UEnhancedInputComponent* InputComponent = Cast<UEnhancedInputComponent>(PlayerController->InputComponent))
	{
		BindInputActions();
	}
}


void UPlayerInputComponent::MoveForward(float Value)
{
	// Find the owning character and call its movement function
	ACharacter* CharacterOwner = Cast<ACharacter>(GetOwner());
	if (CharacterOwner)
	{
		// Forward movement along the character's forward direction
		CharacterOwner->AddMovementInput(CharacterOwner->GetActorForwardVector(), Value);
	}
}


void UPlayerInputComponent::MoveRight(float Value)
{
	// Find the owning character and call its movement function
	ACharacter* CharacterOwner = Cast<ACharacter>(GetOwner());
	if (CharacterOwner)
	{
		// Right movement along the character's right direction
		CharacterOwner->AddMovementInput(CharacterOwner->GetActorRightVector(), Value);
	}
}


void UPlayerInputComponent::Jump()
{
	// Find the owning character and trigger jump
	ACharacter* CharacterOwner = Cast<ACharacter>(GetOwner());
	if (CharacterOwner)
	{
		CharacterOwner->Jump();
	}
}


void UPlayerInputComponent::Shoot()
{
	// Implement shooting functionality here
	// This would typically involve spawning projectiles or playing weapon animations
	UE_LOG(LogTemp, Warning, TEXT("Player shooting!"));
}


void UPlayerInputComponent::BindInputActions()
{
	// This function would bind input actions to the corresponding functions
	// Example implementation:
	/*
	if (UEnhancedInputComponent* InputComponent = Cast<UEnhancedInputComponent>(CachedPlayerController->InputComponent))
	{
		// Binding movement actions
		InputComponent->BindAction(MoveForwardAction, ETriggerEvent::Triggered, this, &UPlayerInputComponent::MoveForward);
		InputComponent->BindAction(MoveRightAction, ETriggerEvent::Triggered, this, &UPlayerInputComponent::MoveRight);
		InputComponent->BindAction(JumpAction, ETriggerEvent::Started, this, &UPlayerInputComponent::Jump);
		InputComponent->BindAction(ShootAction, ETriggerEvent::Triggered, this, &UPlayerInputComponent::Shoot);
	}
	*/
}