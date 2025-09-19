.class public Lcom/yanhua/femv2/device/mode/DeviceInfos;
.super Ljava/lang/Object;
.source "DeviceInfos.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static instance:Lcom/yanhua/femv2/device/mode/DeviceInfos;


# instance fields
.field private maps:Ljava/util/concurrent/ConcurrentMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentMap<",
            "Ljava/lang/String;",
            "Lcom/yanhua/femv2/device/mode/DeviceInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceInfos;->maps:Ljava/util/concurrent/ConcurrentMap;

    return-void
.end method

.method public static getInstance()Lcom/yanhua/femv2/device/mode/DeviceInfos;
    .locals 1

    .line 20
    sget-object v0, Lcom/yanhua/femv2/device/mode/DeviceInfos;->instance:Lcom/yanhua/femv2/device/mode/DeviceInfos;

    if-nez v0, :cond_0

    .line 21
    new-instance v0, Lcom/yanhua/femv2/device/mode/DeviceInfos;

    invoke-direct {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfos;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/device/mode/DeviceInfos;->instance:Lcom/yanhua/femv2/device/mode/DeviceInfos;

    .line 23
    :cond_0
    sget-object v0, Lcom/yanhua/femv2/device/mode/DeviceInfos;->instance:Lcom/yanhua/femv2/device/mode/DeviceInfos;

    return-object v0
.end method


# virtual methods
.method public getMaps()Ljava/util/concurrent/ConcurrentMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/ConcurrentMap<",
            "Ljava/lang/String;",
            "Lcom/yanhua/femv2/device/mode/DeviceInfo;",
            ">;"
        }
    .end annotation

    .line 31
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceInfos;->maps:Ljava/util/concurrent/ConcurrentMap;

    return-object v0
.end method

.method public setMaps(Ljava/util/concurrent/ConcurrentMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/ConcurrentMap<",
            "Ljava/lang/String;",
            "Lcom/yanhua/femv2/device/mode/DeviceInfo;",
            ">;)V"
        }
    .end annotation

    .line 27
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/DeviceInfos;->maps:Ljava/util/concurrent/ConcurrentMap;

    return-void
.end method
