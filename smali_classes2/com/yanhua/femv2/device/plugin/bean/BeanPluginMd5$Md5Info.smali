.class public Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Md5Info;
.super Ljava/lang/Object;
.source "BeanPluginMd5.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Md5Info"
.end annotation


# instance fields
.field public Data:Ljava/lang/String;

.field public Type:Ljava/lang/String;

.field public md5:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 32
    iput-object v0, p0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Md5Info;->Data:Ljava/lang/String;

    .line 33
    iput-object v0, p0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Md5Info;->Type:Ljava/lang/String;

    .line 34
    iput-object v0, p0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Md5Info;->md5:Ljava/lang/String;

    return-void
.end method
