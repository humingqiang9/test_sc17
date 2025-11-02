// PlayerInputHandler.h
#pragma once

#include "CoreMinimal.h"
#include "Components/ActorComponent.h"
#include "PlayerInputHandler_93j2k.generated.h"

// Declaration of delegates for input events
DECLARE_DYNAMIC_MULTICAST_DELEGATE(FOnJumpStartedSignature);
DECLARE_DYNAMIC_MULTICAST_DELEGATE(FOnJumpReleasedSignature);

UCLASS(ClassGroup = (Custom), meta = (BlueprintSpawnableComponent))
class UPlayerInputHandlerComponent : public UActorComponent
{
	GENERATED_BODY()

public:
	// Sets default values for this component's properties
	UPlayerInputHandlerComponent();

	// Delegate events for input actions
	UPROPERTY(BlueprintAssignable)
	FOnJumpStartedSignature OnJumpStarted;

	UPROPERTY(BlueprintAssignable)
	FOnJumpReleasedSignature OnJumpReleased;

protected:
	// Called when the game starts
	virtual void InitializeComponent() override;

	// Setup input bindings
	void SetupInputBindings();

public:
	// Called every frame
	virtual void TickComponent(float DeltaTime, UEnum* TickType, FActorComponentTickFunction* ThisTickFunction) override;

	// Input callback functions
	void MoveForward(float Value);
	void MoveRight(float Value);
	void Turn(float Value);
	void LookUp(float Value);
	void JumpPressed();
	void JumpReleased();

	// Function to bind custom input events
	UFUNCTION(BlueprintCallable, Category = "Input")
	void SetupCustomInputBinding(const FString& ActionName, const TFunction<void()>& Callback);
};