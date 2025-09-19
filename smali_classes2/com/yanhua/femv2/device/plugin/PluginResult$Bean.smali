.class public Lcom/yanhua/femv2/device/plugin/PluginResult$Bean;
.super Ljava/lang/Object;
.source "PluginResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/device/plugin/PluginResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Bean"
.end annotation


# instance fields
.field private CODEDATA:Ljava/lang/Object;

.field private CODETYPE:Ljava/lang/String;

.field final synthetic this$0:Lcom/yanhua/femv2/device/plugin/PluginResult;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/device/plugin/PluginResult;)V
    .locals 0

    .line 33
    iput-object p1, p0, Lcom/yanhua/femv2/device/plugin/PluginResult$Bean;->this$0:Lcom/yanhua/femv2/device/plugin/PluginResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 34
    iput-object p1, p0, Lcom/yanhua/femv2/device/plugin/PluginResult$Bean;->CODETYPE:Ljava/lang/String;

    .line 35
    iput-object p1, p0, Lcom/yanhua/femv2/device/plugin/PluginResult$Bean;->CODEDATA:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public getCodeData()Ljava/lang/Object;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/yanhua/femv2/device/plugin/PluginResult$Bean;->CODEDATA:Ljava/lang/Object;

    return-object v0
.end method

.method public getCodeType()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/yanhua/femv2/device/plugin/PluginResult$Bean;->CODETYPE:Ljava/lang/String;

    return-object v0
.end method

.method public setCodeData(Ljava/lang/Object;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/yanhua/femv2/device/plugin/PluginResult$Bean;->CODEDATA:Ljava/lang/Object;

    return-void
.end method

.method public setCodeType(Ljava/lang/String;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/yanhua/femv2/device/plugin/PluginResult$Bean;->CODETYPE:Ljava/lang/String;

    return-void
.end method
