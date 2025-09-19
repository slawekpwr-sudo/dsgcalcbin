.class public Lcom/yanhua/femv2/device/mode/DeviceAuthInfoList;
.super Ljava/lang/Object;
.source "DeviceAuthInfoList.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field private deviceAuthInfoList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;",
            ">;)V"
        }
    .end annotation

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfoList;->deviceAuthInfoList:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addItem(Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;)V
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfoList;->deviceAuthInfoList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public getDeviceAuthInfoList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;",
            ">;"
        }
    .end annotation

    .line 18
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfoList;->deviceAuthInfoList:Ljava/util/List;

    return-object v0
.end method

.method public getItem(I)Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfoList;->deviceAuthInfoList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;

    return-object p1
.end method

.method public setDeviceAuthInfoList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;",
            ">;)V"
        }
    .end annotation

    .line 22
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfoList;->deviceAuthInfoList:Ljava/util/List;

    return-void
.end method
