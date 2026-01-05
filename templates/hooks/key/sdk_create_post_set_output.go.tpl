    policy, err := rm.getPolicy(ctx, &resource{ko})
    if err != nil {
        return &resource{ko}, err
    }
    ko.Spec.Policy = policy
    err = rm.updateKeyRotation(ctx, &resource{ko})
    if err != nil {
        return &resource{ko}, err
    }
    publicKey, err := rm.getPublicKey(ctx, &resource{ko})
    if err != nil {
        return &resource{ko}, err
    }
    ko.Status.PublicKey = publicKey