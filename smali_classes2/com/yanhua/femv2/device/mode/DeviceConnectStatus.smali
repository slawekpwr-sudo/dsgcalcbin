.class public Lcom/yanhua/femv2/device/mode/DeviceConnectStatus;
.super Ljava/lang/Object;
.source "DeviceConnectStatus.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field private mStatus:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-boolean p1, p0, Lcom/yanhua/femv2/device/mode/DeviceConnectStatus;->mStatus:Z

    return-void
.end method


# virtual methods
.method public isConnect()Z
    .locals 1

    .line 26
    iget-boolean v0, p0, Lcom/yanhua/femv2/device/mode/DeviceConnectStatus;->mStatus:Z

    return v0
.end method

.method public setStatus(Z)V
    .locals 0

    .line 22
    iput-boolean p1, p0, Lcom/yanhua/femv2/device/mode/DeviceConnectStatus;->mStatus:Z

    return-void
.end method
