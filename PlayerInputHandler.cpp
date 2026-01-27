// Copyright Epic Games, Inc. All Rights Reserved.

#include "PlayerInputHandler.h"
#include "GameFramework/PlayerController.h"
#include "Kismet/GameplayStatics.h"

// Sets default values for this component's properties
APlayerInputHandler::APlayerInputHandler()
{
// Set this actor to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
PrimaryActorTick.bCanEverTick = true;

// Default sensitivity values
MouseSensitivity = 0.25f;
JumpHeight = 500.0f;
}

// Called when the game starts or when spawned
void APlayerInputHandler::BeginPlay()
{
Super::BeginPlay();

// Get the player controller
PlayerControllerRef = Cast<APlayerController>(GetController());

if (PlayerControllerRef)
{
UE_LOG(LogTemp, Log, TEXT("Player Input Handler initialized successfully!"));
}
}

// Called every frame
void APlayerInputHandler::Tick(float DeltaTime)
{
Super::Tick(DeltaTime);

// Handle continuous input updates here if needed
}

// Setup Player Input
void APlayerInputHandler::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
Super::SetupPlayerInputComponent(PlayerInputComponent);

if (PlayerInputComponent)
{
// Axis Bindings - Movement
PlayerInputComponent->BindAxis("MoveForward", this, &APlayerInputHandler::MoveForward);
PlayerInputComponent->BindAxis("MoveRight", this, &APlayerInputHandler::MoveRight);
PlayerInputComponent->BindAxis("Turn", this, &APlayerInputHandler::Turn);
PlayerInputComponent->BindAxis("LookUp", this, &APlayerInputHandler::LookUp);

// Action Bindings
PlayerInputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler::JumpPressed);
PlayerInputComponent->BindAction("Jump", IE_Released, this, &APlayerInputHandler::JumpReleased);
PlayerInputComponent->BindAction("Interact", IE_Pressed, this, &APlayerInputHandler::InteractPressed);
PlayerInputComponent->BindAction("Fire", IE_Pressed, this, &APlayerInputHandler::FirePressed);
PlayerInputComponent->BindAction("PauseMenu", IE_Pressed, this, &APlayerInputHandler::OpenPauseMenu);

// Mouse sensitivity settings
PlayerControllerRef->bEnableMouseOverEvents = true;
PlayerControllerRef->bShowMouseCursor = false;
PlayerControllerRef->SetMouseLocation(GetWorld()->GetWindowSize().X / 2, GetWorld()->GetWindowSize().Y / 2);
}
}

// Input Functions
void APlayerInputHandler::MoveForward(float Value)
{
if (Value != 0.0f && PlayerControllerRef)
{
FRotator ControlRotation = PlayerControllerRef->GetControlRotation();
ControlRotation.Pitch = 0.0f;
ControlRotation.Roll = 0.0f;

AddMovementInput(ControlRotation.Vector(), Value);
}
}

void APlayerInputHandler::MoveRight(float Value)
{
if (Value != 0.0f && PlayerControllerRef)
{
FRotator ControlRotation = PlayerControllerRef->GetControlRotation();
ControlRotation.Pitch = 0.0f;
ControlRotation.Roll = 0.0f;

const FVector RightVector = FRotationMatrix(ControlRotation).GetScaledAxis(EAxis::Y);
AddMovementInput(RightVector, Value);
}
}

void APlayerInputHandler::Turn(float Value)
{
if (PlayerControllerRef)
{
AddControllerYawInput(Value * MouseSensitivity);
}
}

void APlayerInputHandler::LookUp(float Value)
{
if (PlayerControllerRef)
{
AddControllerPitchInput(Value * MouseSensitivity);
}
}

void APlayerInputHandler::JumpPressed()
{
ACharacter* Character = Cast<ACharacter>(this);
if (Character)
{
Character->Jump();
UE_LOG(LogTemp, Log, TEXT("Jump pressed!"));
}
}

void APlayerInputHandler::JumpReleased()
{
ACharacter* Character = Cast<ACharacter>(this);
if (Character)
{
Character->StopJumping();
}
}

void APlayerInputHandler::InteractPressed()
{
UE_LOG(LogTemp, Log, TEXT("Interact action pressed!"));
OnInteract.Broadcast();
}

void APlayerInputHandler::FirePressed()
{
UE_LOG(LogTemp, Log, TEXT("Fire action pressed!"));
OnFire.Broadcast();
}

void APlayerInputHandler::OpenPauseMenu()
{
UE_LOG(LogTemp, Log, TEXT("Opening pause menu..."));
OnPauseMenuOpened.Broadcast();
}

void APlayerInputHandler::TogglePauseMenu()
{
if (PlayerControllerRef)
{
bool bNewVisibility = !PlayerControllerRef->bShowMouseCursor;
PlayerControllerRef->bShowMouseCursor = bNewVisibility;
PlayerControllerRef->bEnableClickEvents = bNewVisibility;
PlayerControllerRef->bEnableMouseOverEvents = bNewVisibility;

// Capture/release mouse
if (bNewVisibility)
{
PlayerControllerRef->bLockMouseToViewportCenter = false;
}
else
{
PlayerControllerRef->SetMouseLocation(GetWorld()->GetWindowSize().X / 2, GetWorld()->GetWindowSize().Y / 2);
PlayerControllerRef->bLockMouseToViewportCenter = true;
}
}
}

void APlayerInputHandler::SetMouseSensitivity(float NewSensitivity)
{
if (NewSensitivity >= 0.1f && NewSensitivity <= 2.0f)
{
MouseSensitivity = NewSensitivity;
UE_LOG(LogTemp, Log, TEXT("Mouse sensitivity set to: %f"), MouseSensitivity);
}
}

float APlayerInputHandler::GetMouseSensitivity() const
{
return MouseSensitivity;
}
