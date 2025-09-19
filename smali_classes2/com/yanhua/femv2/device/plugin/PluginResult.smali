.class public Lcom/yanhua/femv2/device/plugin/PluginResult;
.super Ljava/lang/Object;
.source "PluginResult.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/device/plugin/PluginResult$Bean;
    }
.end annotation


# static fields
.field public static final STATUS_FAIL:Ljava/lang/String; = "1"

.field public static final STATUS_OK:Ljava/lang/String; = "0"


# instance fields
.field private bean:Lcom/yanhua/femv2/device/plugin/PluginResult$Bean;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 10
    iput-object v0, p0, Lcom/yanhua/femv2/device/plugin/PluginResult;->bean:Lcom/yanhua/femv2/device/plugin/PluginResult$Bean;

    .line 13
    new-instance v0, Lcom/yanhua/femv2/device/plugin/PluginResult$Bean;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/device/plugin/PluginResult$Bean;-><init>(Lcom/yanhua/femv2/device/plugin/PluginResult;)V

    iput-object v0, p0, Lcom/yanhua/femv2/device/plugin/PluginResult;->bean:Lcom/yanhua/femv2/device/plugin/PluginResult$Bean;

    .line 14
    iget-object v0, p0, Lcom/yanhua/femv2/device/plugin/PluginResult;->bean:Lcom/yanhua/femv2/device/plugin/PluginResult$Bean;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/device/plugin/PluginResult$Bean;->setCodeType(Ljava/lang/String;)V

    .line 15
    iget-object p1, p0, Lcom/yanhua/femv2/device/plugin/PluginResult;->bean:Lcom/yanhua/femv2/device/plugin/PluginResult$Bean;

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/device/plugin/PluginResult$Bean;->setCodeData(Ljava/lang/Object;)V

    return-void
.end method

.method public static json(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    .line 29
    new-instance v0, Lcom/yanhua/femv2/device/plugin/PluginResult;

    invoke-direct {v0, p0, p1}, Lcom/yanhua/femv2/device/plugin/PluginResult;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    .line 30
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/plugin/PluginResult;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 20
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    .line 21
    iget-object v1, p0, Lcom/yanhua/femv2/device/plugin/PluginResult;->bean:Lcom/yanhua/femv2/device/plugin/PluginResult$Bean;

    invoke-virtual {v0, v1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
