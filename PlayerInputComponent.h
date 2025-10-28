#pragma once

#include "CoreMinimal.h"
#include "Components/ActorComponent.h"
#include "PlayerInputComponent.generated.h"

UCLASS( ClassGroup=(Custom), meta=(BlueprintSpawnableComponent) )
class UNREALINPUT_API UPlayerInputComponent : public UActorComponent
{
	GENERATED_BODY()

public:	
	// Sets default values for this component's properties
	UPlayerInputComponent();

protected:
	// Called when the game starts
	virtual void BeginPlay() override;

public:	
	// Called every frame
	virtual void TickComponent(float DeltaTime, ELevelTick TickType, FActorComponentTickFunction* ThisTickFunction) override;

	// Input handling functions
	void SetupInputBinding(class APlayerController* PlayerController);
	
	// Movement input functions
	void MoveForward(float Value);
	void MoveRight(float Value);
	
	// Action input functions
	void Jump();
	void Shoot();
	
	// Input binding functions
	void BindInputActions();

private:
	// Reference to the owning player controller
	class APlayerController* CachedPlayerController;
};